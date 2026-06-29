# Thrasher

A small, hackable **remote-control** server and client built on WebSockets.

Thrasher lets a client connect to a host and run named commands against it.
It ships with a tiny command registry, a CLI client, and a typed wire
protocol — the scaffolding you need to build out real remote-control actions
without reinventing the transport.

## Architecture

```
client (CLI)  ──ws──>  server  ──>  command registry
        <──result──         <──     handler output
```

- **`src/shared/protocol.ts`** — the JSON message types (`command`,
  `result`, `event`) shared by both sides, plus a safe `parseMessage`.
- **`src/server/`** — the WebSocket server (`index.ts`) and the command
  registry (`commands.ts`), the main place you add new actions.
- **`src/client/cli.ts`** — a one-shot command-line client.

## Getting started

```bash
npm install

# Run the server (defaults to ws://localhost:8787)
npm run dev

# In another terminal, send a command
npm run client -- ping
npm run client -- echo hello world
npm run client -- help
```

For a built distribution:

```bash
npm run build
npm start            # runs the server from dist/
node dist/client/cli.js ping
```

## Configuration

| Variable        | Default                 | Description                  |
| --------------- | ----------------------- | ---------------------------- |
| `THRASHER_PORT` | `8787`                  | Port the server listens on.  |
| `THRASHER_URL`  | `ws://localhost:8787`   | Server URL used by the CLI.  |

The CLI also accepts `--url ws://host:port` to override `THRASHER_URL`.

## Adding a command

Commands are registered in `src/server/commands.ts`:

```ts
register("uptime", () => `${process.uptime().toFixed(0)}s`);
```

Each handler receives `string[]` args and returns a string (or a promise of
one). Throwing produces a failed `result` with the error message.

## Scripts

| Script              | Purpose                                  |
| ------------------- | ---------------------------------------- |
| `npm run dev`       | Run the server with live reload (tsx).   |
| `npm run client`    | Run the CLI client.                      |
| `npm run build`     | Compile TypeScript to `dist/`.           |
| `npm start`         | Run the compiled server.                 |
| `npm run typecheck` | Type-check without emitting.             |
| `npm test`          | Run the unit tests.                      |

## Security note

This scaffold has **no authentication** and runs commands as whatever user
the server process runs as. Do not expose it on an untrusted network without
adding an auth layer (e.g. a shared token checked on connection) and
restricting the command set.

## License

MIT — see [LICENSE](./LICENSE).
