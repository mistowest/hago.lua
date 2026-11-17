//! Rust core for the LuaJIT client.
//!
//! The split mirrors a native extension: Rust owns the pieces that are painful
//! in Lua (TLS HTTP, WebSocket, block ciphers, JSON, a one-shot loopback
//! server), while the protocol itself lives in Lua. The only handle that
//! crosses the boundary is the open WebSocket; everything else takes and
//! returns plain Lua values.

use std::fs::File;
use std::io::{Read, Write};
use std::net::TcpListener;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use base64::{engine::general_purpose::STANDARD as B64, Engine as _};
use cbc::cipher::block_padding::Pkcs7;
use cbc::cipher::{BlockDecryptMut, BlockEncryptMut, KeyIvInit};
use mlua::prelude::*;
use serde_json::{Map as JsonMap, Value as Json};
use tungstenite::client::IntoClientRequest;
use tungstenite::http::{HeaderName, HeaderValue};
use tungstenite::stream::MaybeTlsStream;
use tungstenite::{Message, WebSocket};

type Socket = WebSocket<MaybeTlsStream<std::net::TcpStream>>;

type TripleDesEnc = cbc::Encryptor<des::TdesEde3>;
type TripleDesDec = cbc::Decryptor<des::TdesEde3>;

fn lua_err(message: impl Into<String>) -> LuaError {
    LuaError::RuntimeError(message.into())
}

fn bytes(value: LuaString) -> Vec<u8> {
    value.as_bytes().to_vec()
}

fn hex(raw: &[u8]) -> String {
    let mut out = String::with_capacity(raw.len() * 2);
    for byte in raw {
        out.push_str(&format!("{byte:02x}"));
    }
    out
}

// -- JSON ------------------------------------------------------------------

fn json_from_lua(value: LuaValue) -> LuaResult<Json> {
    Ok(match value {
        LuaValue::Nil => Json::Null,
        LuaValue::Boolean(b) => Json::Bool(b),
        LuaValue::Integer(i) => Json::from(i),
        LuaValue::Number(n) => Json::from(n),
        LuaValue::String(s) => Json::String(s.to_str()?.to_string()),
        LuaValue::Table(t) => {
            let len = t.raw_len();
            let mut total = 0usize;
            let mut only_sequence = true;
            for pair in t.pairs::<LuaValue, LuaValue>() {
                let (key, _) = pair?;
                total += 1;
                match key {
                    LuaValue::Integer(i) if i >= 1 && (i as usize) <= len => {}
                    _ => only_sequence = false,
                }
            }
            if total > 0 && only_sequence && total == len {
                let mut items = Vec::with_capacity(len);
                for index in 1..=len {
                    items.push(json_from_lua(t.raw_get(index)?)?);
                }
                Json::Array(items)
            } else {
                let mut map = JsonMap::new();
                for pair in t.pairs::<String, LuaValue>() {
                    let (key, item) = pair?;
                    map.insert(key, json_from_lua(item)?);
                }
                Json::Object(map)
            }
        }
        other => return Err(lua_err(format!("cannot encode {} as JSON", other.type_name()))),
    })
}

fn json_to_lua(lua: &Lua, value: &Json) -> LuaResult<LuaValue> {
    Ok(match value {
        Json::Null => LuaValue::Nil,
        Json::Bool(b) => LuaValue::Boolean(*b),
        Json::Number(n) => {
            if let Some(i) = n.as_i64() {
                LuaValue::Integer(i)
            } else {
                LuaValue::Number(n.as_f64().unwrap_or(0.0))
            }
        }
        Json::String(s) => LuaValue::String(lua.create_string(s)?),
        Json::Array(items) => {
            let table = lua.create_table_with_capacity(items.len(), 0)?;
            for (index, item) in items.iter().enumerate() {
                table.raw_set(index + 1, json_to_lua(lua, item)?)?;
            }
            LuaValue::Table(table)
        }
        Json::Object(map) => {
            let table = lua.create_table_with_capacity(0, map.len())?;
            for (key, item) in map {
                table.raw_set(key.as_str(), json_to_lua(lua, item)?)?;
            }
            LuaValue::Table(table)
        }
    })
}

// -- HTTP ------------------------------------------------------------------

fn client() -> &'static reqwest::blocking::Client {
    use std::sync::OnceLock;
    static CLIENT: OnceLock<reqwest::blocking::Client> = OnceLock::new();
    CLIENT.get_or_init(|| {
        reqwest::blocking::Client::builder()
            .gzip(true)
            .connect_timeout(Duration::from_secs(10))
            .build()
            .expect("HTTP client")
    })
}

/// `post(url, body, headers, timeout_ms)` -> `{status, body, headers, elapsed_ms}`
fn post(
    _lua: &Lua,
    (url, body, headers, timeout_ms): (
        String,
        Option<LuaString>,
        Option<LuaTable>,
        Option<u64>,
    ),
) -> LuaResult<LuaTable> {
    let started = Instant::now();
    let mut request = client()
        .post(&url)
        .timeout(Duration::from_millis(timeout_ms.unwrap_or(20_000)));

    if let Some(table) = headers {
        for pair in table.pairs::<String, String>() {
            let (name, value) = pair?;
            request = request.header(name, value);
        }
    }
    if let Some(raw) = body {
        request = request.body(bytes(raw));
    }

    let response = request
        .send()
        .map_err(|err| lua_err(format!("{url}: {err}")))?;
    collect(_lua, response, started)
}

/// Turn a finished request into `{status, body, headers, elapsed_ms, final_url}`.
fn collect(
    lua: &Lua,
    response: reqwest::blocking::Response,
    started: Instant,
) -> LuaResult<LuaTable> {
    let status = response.status().as_u16();
    let final_url = response.url().to_string();
    let elapsed_ms = started.elapsed().as_millis() as i64;

    let header_table = lua.create_table()?;
    for (name, value) in response.headers() {
        header_table.set(name.as_str(), value.to_str().unwrap_or("").to_string())?;
    }

    let mut raw = Vec::new();
    let mut reader = response;
    reader
        .read_to_end(&mut raw)
        .map_err(|err| lua_err(format!("{final_url}: {err}")))?;

    let out = lua.create_table()?;
    out.set("status", status)?;
    out.set("body", lua.create_string(&raw)?)?;
    out.set("headers", header_table)?;
    out.set("elapsed_ms", elapsed_ms)?;
    out.set("final_url", final_url)?;
    Ok(out)
}

/// `get(url, headers, timeout_ms)` -> `{status, body, headers, elapsed_ms, final_url}`
///
/// Redirects are followed (the default policy, up to 10), and `final_url` is
/// where the chain ended: that is how an invite link turns into a channel id.
fn get(
    lua: &Lua,
    (url, headers, timeout_ms): (String, Option<LuaTable>, Option<u64>),
) -> LuaResult<LuaTable> {
    let started = Instant::now();
    let mut request = client()
        .get(&url)
        .timeout(Duration::from_millis(timeout_ms.unwrap_or(10_000)));

    if let Some(table) = headers {
        for pair in table.pairs::<String, String>() {
            let (name, value) = pair?;
            request = request.header(name, value);
        }
    }

    let response = request
        .send()
        .map_err(|err| lua_err(format!("{url}: {err}")))?;
    collect(lua, response, started)
}

/// `sleep_ms(ms)`: pacing for retries and rate limits.
fn sleep_ms(_lua: &Lua, ms: u64) -> LuaResult<()> {
    std::thread::sleep(Duration::from_millis(ms.min(60_000)));
    Ok(())
}

// -- crypto ----------------------------------------------------------------

fn des3_encrypt(
    _lua: &Lua,
    (key, iv, data): (LuaString, LuaString, LuaString),
) -> LuaResult<LuaString> {
    let key = bytes(key);
    let iv = bytes(iv);
    if key.len() != 24 {
        return Err(lua_err(format!("3DES key must be 24 bytes, got {}", key.len())));
    }
    if iv.len() != 8 {
        return Err(lua_err(format!("3DES iv must be 8 bytes, got {}", iv.len())));
    }
    let mut buffer = bytes(data);
    let out = TripleDesEnc::new_from_slices(&key, &iv)
        .map_err(|err| lua_err(format!("3DES: {err}")))?
        .encrypt_padded_vec_mut::<Pkcs7>(&mut buffer);
    _lua.create_string(&out)
}

fn des3_decrypt(
    _lua: &Lua,
    (key, iv, data): (LuaString, LuaString, LuaString),
) -> LuaResult<LuaString> {
    let key = bytes(key);
    let iv = bytes(iv);
    if key.len() != 24 {
        return Err(lua_err(format!("3DES key must be 24 bytes, got {}", key.len())));
    }
    if iv.len() != 8 {
        return Err(lua_err(format!("3DES iv must be 8 bytes, got {}", iv.len())));
    }
    let mut buffer = bytes(data);
    let out = TripleDesDec::new_from_slices(&key, &iv)
        .map_err(|err| lua_err(format!("3DES: {err}")))?
        .decrypt_padded_vec_mut::<Pkcs7>(&mut buffer)
        .map_err(|err| lua_err(format!("3DES: {err}")))?;
    _lua.create_string(&out)
}

fn md5_hex(lua: &Lua, data: LuaString) -> LuaResult<LuaString> {
    use md5::Digest;
    let mut hasher = md5::Md5::new();
    hasher.update(bytes(data));
    lua.create_string(hex(&hasher.finalize()))
}

fn sha256_hex(lua: &Lua, data: LuaString) -> LuaResult<LuaString> {
    use sha2::Digest;
    let mut hasher = sha2::Sha256::new();
    hasher.update(bytes(data));
    lua.create_string(hex(&hasher.finalize()))
}

/// Raw digest, for callers that need the bytes (PKCE S256, JWT checks).
fn sha256_raw(lua: &Lua, data: LuaString) -> LuaResult<LuaString> {
    use sha2::Digest;
    let mut hasher = sha2::Sha256::new();
    hasher.update(bytes(data));
    lua.create_string(hasher.finalize())
}

/// `rand_bytes(n)` -> OS randomness (PKCE verifiers, state).
fn rand_bytes(lua: &Lua, count: usize) -> LuaResult<LuaString> {
    if count == 0 || count > 1024 {
        return Err(lua_err("rand_bytes: count must be 1..=1024"));
    }
    let mut buffer = vec![0u8; count];
    let mut source =
        File::open("/dev/urandom").map_err(|err| lua_err(format!("/dev/urandom: {err}")))?;
    source
        .read_exact(&mut buffer)
        .map_err(|err| lua_err(format!("/dev/urandom: {err}")))?;
    lua.create_string(&buffer)
}

// -- loopback server (OAuth redirect) --------------------------------------

/// `serve_redirect(port, timeout_ms)` -> `{code, state, error, query}`
fn serve_redirect(
    lua: &Lua,
    (port, timeout_ms): (u16, Option<u64>),
) -> LuaResult<LuaTable> {
    let listener = TcpListener::bind(("127.0.0.1", port))
        .map_err(|err| lua_err(format!("cannot listen on 127.0.0.1:{port}: {err}")))?;
    listener
        .set_nonblocking(true)
        .map_err(|err| lua_err(format!("listen: {err}")))?;

    let deadline = Instant::now() + Duration::from_millis(timeout_ms.unwrap_or(300_000));
    loop {
        if Instant::now() > deadline {
            return Err(lua_err("timed out waiting for the OAuth redirect"));
        }
        match listener.accept() {
            Ok((mut socket, _)) => {
                socket
                    .set_read_timeout(Some(Duration::from_secs(10)))
                    .ok();
                let mut buffer = [0u8; 4096];
                let read = socket.read(&mut buffer).unwrap_or(0);
                let request = String::from_utf8_lossy(&buffer[..read]).to_string();
                let target = request
                    .lines()
                    .next()
                    .and_then(|line| line.split_whitespace().nth(1))
                    .unwrap_or("/");
                let query = target.split_once('?').map(|(_, q)| q).unwrap_or("");
                let params = parse_query(query);

                let body = "<html><body><h3>Login received.</h3>\
                            <p>You can close this tab.</p></body></html>";
                let reply = format!(
                    "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=utf-8\r\n\
                     Content-Length: {}\r\nConnection: close\r\n\r\n{}",
                    body.len(),
                    body
                );
                let _ = socket.write_all(reply.as_bytes());

                let out = lua.create_table()?;
                for (name, value) in &params {
                    out.set(name.as_str(), value.as_str())?;
                }
                out.set("code", params.get("code").cloned().unwrap_or_default())?;
                out.set("state", params.get("state").cloned().unwrap_or_default())?;
                out.set("error", params.get("error").cloned().unwrap_or_default())?;
                return Ok(out);
            }
            Err(err) if err.kind() == std::io::ErrorKind::WouldBlock => {
                std::thread::sleep(Duration::from_millis(50));
            }
            Err(err) => return Err(lua_err(format!("listen: {err}"))),
        }
    }
}

fn parse_query(query: &str) -> std::collections::HashMap<String, String> {
    query
        .split('&')
        .filter(|pair| !pair.is_empty())
        .map(|pair| {
            let (key, value) = pair.split_once('=').unwrap_or((pair, ""));
            (percent_decode(key), percent_decode(value))
        })
        .collect()
}

fn percent_decode(input: &str) -> String {
    let raw = input.as_bytes();
    let mut out = Vec::with_capacity(raw.len());
    let mut index = 0;
    while index < raw.len() {
        match raw[index] {
            b'+' => {
                out.push(b' ');
                index += 1;
            }
            b'%' if index + 2 < raw.len() => {
                let hex = std::str::from_utf8(&raw[index + 1..index + 3]).unwrap_or("");
                match u8::from_str_radix(hex, 16) {
                    Ok(byte) => {
                        out.push(byte);
                        index += 3;
                    }
                    Err(_) => {
                        out.push(b'%');
                        index += 1;
                    }
                }
            }
            byte => {
                out.push(byte);
                index += 1;
            }
        }
    }
    String::from_utf8_lossy(&out).to_string()
}

// -- WebSocket -------------------------------------------------------------

/// An open socket. `None` after `close`, so repeated closes are harmless.
struct WsHandle {
    socket: Option<Socket>,
    url: String,
}

fn set_read_timeout(socket: &Socket, timeout: Option<Duration>) -> std::io::Result<()> {
    match socket.get_ref() {
        MaybeTlsStream::Plain(stream) => stream.set_read_timeout(timeout),
        MaybeTlsStream::Rustls(stream) => stream.sock.set_read_timeout(timeout),
        _ => Ok(()),
    }
}

fn set_write_timeout(socket: &Socket, timeout: Option<Duration>) -> std::io::Result<()> {
    match socket.get_ref() {
        MaybeTlsStream::Plain(stream) => stream.set_write_timeout(timeout),
        MaybeTlsStream::Rustls(stream) => stream.sock.set_write_timeout(timeout),
        _ => Ok(()),
    }
}

fn ws_error(err: tungstenite::Error) -> LuaError {
    match err {
        tungstenite::Error::Http(response) => lua_err(format!(
            "websocket handshake rejected: HTTP {}",
            response.status()
        )),
        other => lua_err(format!("websocket: {other}")),
    }
}

impl LuaUserData for WsHandle {
    fn add_methods<M: LuaUserDataMethods<Self>>(methods: &mut M) {
        methods.add_method_mut("send", |_, this, data: LuaString| {
            let socket = this
                .socket
                .as_mut()
                .ok_or_else(|| lua_err("websocket is closed"))?;
            socket.send(Message::Binary(bytes(data))).map_err(ws_error)?;
            socket.flush().map_err(ws_error)?;
            Ok(())
        });

        // `recv(timeout_ms)` -> `data` or `nil, reason`. `reason` is
        // `"timeout"` when nothing arrived in time and `"closed"` when the peer
        // went away.
        methods.add_method_mut("recv", |lua, this, timeout_ms: Option<u64>| {
            let socket = this
                .socket
                .as_mut()
                .ok_or_else(|| lua_err("websocket is closed"))?;
            let deadline =
                Instant::now() + Duration::from_millis(timeout_ms.unwrap_or(5000).max(1));

            loop {
                let remaining = deadline.saturating_duration_since(Instant::now());
                if remaining.is_zero() {
                    return Ok((None, Some("timeout")));
                }
                if let Err(err) = set_read_timeout(socket, Some(remaining)) {
                    return Err(lua_err(format!("websocket timeout: {err}")));
                }

                match socket.read() {
                    Ok(Message::Binary(data)) => {
                        return Ok((Some(lua.create_string(data)?), None))
                    }
                    Ok(Message::Text(text)) => {
                        return Ok((Some(lua.create_string(text.as_bytes())?), None))
                    }
                    Ok(Message::Ping(payload)) => {
                        socket.send(Message::Pong(payload)).map_err(ws_error)?;
                        socket.flush().map_err(ws_error)?;
                    }
                    Ok(Message::Pong(_)) | Ok(Message::Frame(_)) => {}
                    Ok(Message::Close(_)) => return Ok((None, Some("closed"))),
                    Err(tungstenite::Error::Io(err))
                        if err.kind() == std::io::ErrorKind::WouldBlock
                            || err.kind() == std::io::ErrorKind::TimedOut =>
                    {
                        return Ok((None, Some("timeout")))
                    }
                    Err(tungstenite::Error::ConnectionClosed)
                    | Err(tungstenite::Error::AlreadyClosed) => {
                        return Ok((None, Some("closed")))
                    }
                    Err(err) => return Err(ws_error(err)),
                }
            }
        });

        methods.add_method_mut("close", |_, this, ()| {
            if let Some(mut socket) = this.socket.take() {
                let _ = socket.close(None);
                let _ = socket.flush();
            }
            Ok(())
        });

        methods.add_method("url", |_, this, ()| Ok(this.url.clone()));
        methods.add_method("alive", |_, this, ()| Ok(this.socket.is_some()));
    }
}

/// `ws_open(url, headers, timeout_ms)` -> handle. Raises on refusal, including
/// a handshake the server answers with something other than 101.
fn ws_open(
    lua: &Lua,
    (url, headers, timeout_ms): (String, Option<LuaTable>, Option<u64>),
) -> LuaResult<LuaAnyUserData> {
    let mut request = url
        .as_str()
        .into_client_request()
        .map_err(|err| lua_err(format!("websocket url: {err}")))?;
    if let Some(table) = headers {
        for pair in table.pairs::<String, String>() {
            let (name, value) = pair?;
            let name = HeaderName::from_bytes(name.as_bytes())
                .map_err(|err| lua_err(format!("websocket header {name}: {err}")))?;
            let value = HeaderValue::from_str(&value)
                .map_err(|err| lua_err(format!("websocket header value: {err}")))?;
            request.headers_mut().insert(name, value);
        }
    }

    let (socket, _response) = tungstenite::connect(request).map_err(ws_error)?;
    if let Some(ms) = timeout_ms {
        let timeout = Some(Duration::from_millis(ms.max(1)));
        set_read_timeout(&socket, timeout).map_err(|err| lua_err(err.to_string()))?;
        set_write_timeout(&socket, timeout).map_err(|err| lua_err(err.to_string()))?;
    }

    lua.create_userdata(WsHandle {
        socket: Some(socket),
        url,
    })
}

/// `gunzip(bytes)` -> bytes. Realtime frames may arrive gzipped.
fn gunzip(lua: &Lua, data: LuaString) -> LuaResult<LuaString> {
    use flate2::read::GzDecoder;
    let raw = bytes(data);
    let mut decoder = GzDecoder::new(raw.as_slice());
    let mut out = Vec::new();
    decoder
        .read_to_end(&mut out)
        .map_err(|err| lua_err(format!("gzip: {err}")))?;
    lua.create_string(out)
}

// -- misc ------------------------------------------------------------------

fn now_ms(_lua: &Lua, _: ()) -> LuaResult<i64> {
    Ok(SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_millis() as i64)
        .unwrap_or(0))
}

fn uuid4(lua: &Lua, _: ()) -> LuaResult<LuaString> {
    // Time + a monotonic counter + process id is enough for a device uuid.
    use std::sync::atomic::{AtomicU64, Ordering};
    static COUNTER: AtomicU64 = AtomicU64::new(0);
    let nanos = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_nanos() as u64)
        .unwrap_or(0);
    let counter = COUNTER.fetch_add(1, Ordering::Relaxed);
    let pid = std::process::id() as u64;
    let mut hasher = sha2::Sha256::new();
    use sha2::Digest;
    hasher.update(nanos.to_le_bytes());
    hasher.update(counter.to_le_bytes());
    hasher.update(pid.to_le_bytes());
    let digest = hasher.finalize();
    lua.create_string(hex(&digest[..16]))
}

#[mlua::lua_module]
fn hago_core(lua: &Lua) -> LuaResult<LuaTable> {
    let exports = lua.create_table()?;

    exports.set("post", lua.create_function(post)?)?;
    exports.set("get", lua.create_function(get)?)?;
    exports.set("sleep_ms", lua.create_function(sleep_ms)?)?;
    exports.set(
        "serve_redirect",
        lua.create_function(serve_redirect)?,
    )?;

    exports.set("des3_encrypt", lua.create_function(des3_encrypt)?)?;
    exports.set("des3_decrypt", lua.create_function(des3_decrypt)?)?;
    exports.set("md5_hex", lua.create_function(md5_hex)?)?;
    exports.set("sha256_hex", lua.create_function(sha256_hex)?)?;
    exports.set("sha256_raw", lua.create_function(sha256_raw)?)?;
    exports.set("rand_bytes", lua.create_function(rand_bytes)?)?;

    exports.set(
        "b64_encode",
        lua.create_function(|lua, data: LuaString| lua.create_string(B64.encode(bytes(data))))?,
    )?;
    exports.set(
        "b64_decode",
        lua.create_function(|lua, data: LuaString| {
            let raw = B64
                .decode(bytes(data))
                .map_err(|err| lua_err(format!("base64: {err}")))?;
            lua.create_string(raw)
        })?,
    )?;

    exports.set(
        "json_encode",
        lua.create_function(|_, value: LuaValue| {
            json_from_lua(value).and_then(|json| {
                serde_json::to_string(&json).map_err(|err| lua_err(format!("json: {err}")))
            })
        })?,
    )?;
    exports.set(
        "json_decode",
        lua.create_function(|lua, text: String| {
            let json: Json = serde_json::from_str(&text)
                .map_err(|err| lua_err(format!("json: {err}")))?;
            json_to_lua(lua, &json)
        })?,
    )?;

    exports.set("now_ms", lua.create_function(now_ms)?)?;
    exports.set("uuid4", lua.create_function(uuid4)?)?;
    exports.set("ws_open", lua.create_function(ws_open)?)?;
    exports.set("gunzip", lua.create_function(gunzip)?)?;
    exports.set("version", "0.1.0")?;

    Ok(exports)
}
