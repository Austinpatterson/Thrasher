/**
 * Thrasher remote-control server.
 *
 * Listens for WebSocket connections and executes `command` messages against
 * the command registry, replying with `result` messages. Configure the port
 * with the THRASHER_PORT environment variable (default 8787).
 */

import { WebSocketServer, type WebSocket } from "ws";
import { execute, list } from "./commands.js";
import {
  parseMessage,
  type ResultMessage,
  type EventMessage,
} from "../shared/protocol.js";

const PORT = Number(process.env.THRASHER_PORT ?? 8787);

function send(ws: WebSocket, message: ResultMessage | EventMessage): void {
  ws.send(JSON.stringify(message));
}

async function handleCommand(
  ws: WebSocket,
  id: string,
  name: string,
  args: string[],
): Promise<void> {
  try {
    const output = await execute(name, args);
    send(ws, { type: "result", id, ok: true, output });
  } catch (err) {
    const error = err instanceof Error ? err.message : String(err);
    send(ws, { type: "result", id, ok: false, error });
  }
}

export function startServer(port = PORT): WebSocketServer {
  const wss = new WebSocketServer({ port });

  wss.on("connection", (ws) => {
    // Greet the client with the available command set.
    send(ws, {
      type: "event",
      channel: "status",
      payload: { connected: true, commands: list() },
    });

    ws.on("message", (data) => {
      const message = parseMessage(data.toString());
      if (!message || message.type !== "command") {
        send(ws, {
          type: "result",
          id: "unknown",
          ok: false,
          error: "malformed or unsupported message",
        });
        return;
      }
      void handleCommand(ws, message.id, message.name, message.args ?? []);
    });
  });

  wss.on("listening", () => {
    console.log(`[thrasher] listening on ws://localhost:${port}`);
  });

  return wss;
}

// Start automatically when run directly (not when imported in tests).
if (import.meta.url === `file://${process.argv[1]}`) {
  startServer();
}
