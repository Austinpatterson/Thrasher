/**
 * Thrasher command-line client.
 *
 * Connects to a Thrasher server, sends a single command, prints the result,
 * and exits. Usage:
 *
 *   thrasher <command> [args...]
 *   thrasher --url ws://host:8787 ping
 *
 * The server URL defaults to THRASHER_URL or ws://localhost:8787.
 */

import { WebSocket } from "ws";
import { parseMessage, type CommandMessage } from "../shared/protocol.js";

interface ParsedArgs {
  url: string;
  name: string;
  args: string[];
}

function parseArgv(argv: string[]): ParsedArgs | null {
  let url = process.env.THRASHER_URL ?? "ws://localhost:8787";
  const rest: string[] = [];

  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === "--url") {
      const next = argv[++i];
      if (!next) return null;
      url = next;
    } else {
      rest.push(argv[i]);
    }
  }

  if (rest.length === 0) return null;
  return { url, name: rest[0], args: rest.slice(1) };
}

function newId(): string {
  // Good enough to correlate a single in-flight request per CLI invocation.
  return Math.random().toString(36).slice(2);
}

function run(parsed: ParsedArgs): Promise<number> {
  return new Promise((resolve) => {
    const ws = new WebSocket(parsed.url);
    const id = newId();

    const timeout = setTimeout(() => {
      console.error("[thrasher] timed out waiting for result");
      ws.terminate();
      resolve(1);
    }, 10_000);

    ws.on("open", () => {
      const command: CommandMessage = {
        type: "command",
        id,
        name: parsed.name,
        args: parsed.args,
      };
      ws.send(JSON.stringify(command));
    });

    ws.on("message", (data) => {
      const message = parseMessage(data.toString());
      // Ignore greeting/status events; wait for our matching result.
      if (!message || message.type !== "result" || message.id !== id) return;

      clearTimeout(timeout);
      if (message.ok) {
        if (message.output) console.log(message.output);
        ws.close();
        resolve(0);
      } else {
        console.error(`[thrasher] error: ${message.error}`);
        ws.close();
        resolve(1);
      }
    });

    ws.on("error", (err) => {
      clearTimeout(timeout);
      console.error(`[thrasher] connection error: ${err.message}`);
      resolve(1);
    });
  });
}

const parsed = parseArgv(process.argv.slice(2));
if (!parsed) {
  console.error("usage: thrasher [--url ws://host:port] <command> [args...]");
  process.exit(2);
}

run(parsed).then((code) => process.exit(code));
