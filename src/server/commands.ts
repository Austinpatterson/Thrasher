/**
 * Command registry for the Thrasher server.
 *
 * A command is a named, async function that receives string arguments and
 * returns output text. Register your own remote-control actions here — this
 * is the main extension point of the scaffold.
 */

export type CommandHandler = (args: string[]) => Promise<string> | string;

const registry = new Map<string, CommandHandler>();

/** Register (or replace) a command handler by name. */
export function register(name: string, handler: CommandHandler): void {
  registry.set(name, handler);
}

/** List the names of all registered commands. */
export function list(): string[] {
  return [...registry.keys()].sort();
}

/**
 * Execute a registered command. Throws if the command is unknown so the
 * caller can translate it into a failed result.
 */
export async function execute(name: string, args: string[]): Promise<string> {
  const handler = registry.get(name);
  if (!handler) {
    throw new Error(`unknown command: ${name}`);
  }
  return await handler(args);
}

// --- Built-in commands -----------------------------------------------------

register("ping", () => "pong");

register("echo", (args) => args.join(" "));

register("help", () => `available commands: ${list().join(", ")}`);
