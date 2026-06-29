import { test } from "node:test";
import assert from "node:assert/strict";
import { execute, list, register } from "./commands.js";

test("built-in ping returns pong", async () => {
  assert.equal(await execute("ping", []), "pong");
});

test("echo joins arguments", async () => {
  assert.equal(await execute("echo", ["a", "b", "c"]), "a b c");
});

test("unknown command throws", async () => {
  await assert.rejects(() => execute("nope", []), /unknown command: nope/);
});

test("register adds a command and list includes it", async () => {
  register("double", (args) => String(Number(args[0]) * 2));
  assert.ok(list().includes("double"));
  assert.equal(await execute("double", ["21"]), "42");
});
