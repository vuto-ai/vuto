#!/usr/bin/env node
import process from "node:process";

const VERSION = "1.0.0";
const URL_ = process.env.VUTO_MCP_URL || "https://vuto.ai/mcp";
const KEY = process.env.VUTO_API_KEY || "";
const TIMEOUT_MS = 45000;

const args = process.argv.slice(2);
if (args.includes("--help") || args.includes("-h")) {
  process.stdout.write(
    `vuto-mcp ${VERSION}\n\n` +
    "Usage: vuto-mcp [--help] [--version]\n\n" +
    "Bridges newline-delimited JSON-RPC 2.0 on stdio to Vuto Streamable HTTP MCP.\n\n" +
    "Env:\n" +
    "  VUTO_MCP_URL   Endpoint URL (default https://vuto.ai/mcp)\n" +
    "  VUTO_API_KEY   Optional bearer token (required for tools/call)\n"
  );
  process.exit(0);
}
if (args.includes("--version") || args.includes("-v")) {
  process.stdout.write(`${VERSION}\n`);
  process.exit(0);
}

let sessionId = null;
const write = (obj) => process.stdout.write(`${JSON.stringify(obj)}\n`);
const log = (msg) => process.stderr.write(`[vuto-mcp] ${msg}\n`);

function headers() {
  const h = {
    "Content-Type": "application/json",
    "Accept": "application/json, text/event-stream",
    "User-Agent": `vuto-mcp/${VERSION}`
  };
  if (KEY) h["Authorization"] = `Bearer ${KEY}`;
  if (sessionId) h["Mcp-Session-Id"] = sessionId;
  return h;
}

function flushSseEvent(lines) {
  const dataLines = [];
  for (const raw of lines) {
    const line = raw.replace(/\r$/u, "");
    if (line.startsWith("data:")) dataLines.push(line.slice(5).trimStart());
  }
  const payload = dataLines.join("\n").trim();
  if (payload && payload !== "[DONE]") process.stdout.write(`${payload}\n`);
}

async function emitBody(res, hasId) {
  if (res.status === 202 || res.status === 204 || !res.body) return;
  const ct = (res.headers.get("content-type") || "").toLowerCase();
  if (ct.includes("text/event-stream")) {
    const reader = res.body.getReader();
    const dec = new TextDecoder();
    let buf = "";
    let eventLines = [];
    for (;;) {
      const { value, done } = await reader.read();
      if (done) break;
      buf += dec.decode(value, { stream: true });
      let idx;
      while ((idx = buf.indexOf("\n")) !== -1) {
        const line = buf.slice(0, idx).replace(/\r$/u, "");
        buf = buf.slice(idx + 1);
        if (line === "") {
          if (eventLines.length > 0) {
            flushSseEvent(eventLines);
            eventLines = [];
          }
        } else {
          eventLines.push(line);
        }
      }
    }
    const tail = buf.replace(/\r$/u, "");
    if (tail) eventLines.push(tail);
    if (eventLines.length > 0) flushSseEvent(eventLines);
    return;
  }
  const text = (await res.text()).trim();
  if (!text) return;
  if (hasId) process.stdout.write(`${text}\n`);
}

async function forward(msg) {
  const isObj = msg !== null && typeof msg === "object" && !Array.isArray(msg);
  const hasId = isObj && Object.prototype.hasOwnProperty.call(msg, "id") && msg.id !== undefined;
  const ac = new AbortController();
  const timer = setTimeout(() => ac.abort(), TIMEOUT_MS);
  try {
    const res = await fetch(URL_, {
      method: "POST",
      headers: headers(),
      body: JSON.stringify(msg),
      signal: ac.signal
    });
    const sid = res.headers.get("mcp-session-id");
    if (sid) sessionId = sid;
    if (!res.ok) {
      const body = await res.text().catch(() => "");
      throw new Error(`HTTP ${res.status}${body ? `: ${body.slice(0, 200)}` : ""}`);
    }
    await emitBody(res, hasId);
  } catch (err) {
    const message = err?.name === "AbortError" ? "Request timed out after 45s" : (err?.message || String(err));
    log(message);
    if (hasId) write({ jsonrpc: "2.0", id: msg.id, error: { code: -32000, message } });
  } finally {
    clearTimeout(timer);
  }
}

let buf = "";
let queue = Promise.resolve();
function enqueue(line) {
  const trimmed = line.trim();
  if (!trimmed) return;
  let msg;
  try {
    msg = JSON.parse(trimmed);
  } catch {
    log("Skipping invalid JSON line");
    return;
  }
  queue = queue.then(() => forward(msg)).catch(() => undefined);
}

process.stdin.setEncoding("utf8");
process.stdin.on("data", (chunk) => {
  buf += chunk;
  let idx;
  while ((idx = buf.indexOf("\n")) !== -1) {
    enqueue(buf.slice(0, idx));
    buf = buf.slice(idx + 1);
  }
});
process.stdin.on("end", () => {
  if (buf.trim()) enqueue(buf);
});
