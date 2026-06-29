/**
 * Wire protocol shared between the Thrasher server and its clients.
 *
 * Messages are JSON objects exchanged over a WebSocket connection. Every
 * message has a `type` discriminator. Commands flow client -> server and are
 * acknowledged with a matching `result` (correlated by `id`). The server may
 * also push unsolicited `event` messages to subscribed clients.
 */

/** A command issued by a client to be executed on the host. */
export interface CommandMessage {
  type: "command";
  /** Correlation id echoed back on the matching result. */
  id: string;
  /** Name of the registered command to run. */
  name: string;
  /** Positional arguments for the command. */
  args?: string[];
}

/** The outcome of a previously issued command. */
export interface ResultMessage {
  type: "result";
  /** Correlation id matching the originating command. */
  id: string;
  ok: boolean;
  /** Human-readable output on success, or error message on failure. */
  output?: string;
  error?: string;
}

/** An unsolicited notification pushed from server to client. */
export interface EventMessage {
  type: "event";
  /** Event channel name, e.g. "status". */
  channel: string;
  payload: unknown;
}

export type ClientMessage = CommandMessage;
export type ServerMessage = ResultMessage | EventMessage;
export type Message = ClientMessage | ServerMessage;

/** Narrowing parse for incoming raw data. Returns null on malformed input. */
export function parseMessage(raw: string): Message | null {
  let value: unknown;
  try {
    value = JSON.parse(raw);
  } catch {
    return null;
  }
  if (typeof value !== "object" || value === null) return null;
  const type = (value as { type?: unknown }).type;
  if (type === "command" || type === "result" || type === "event") {
    return value as Message;
  }
  return null;
}
