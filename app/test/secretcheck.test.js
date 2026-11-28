const test = require("node:test");
const assert = require("node:assert");
const request = require("supertest");
const app = require("../server");

test("secretcheck reports unavailable when SECRET_ID is not set", async () => {
  delete process.env.SECRET_ID;
  const res = await request(app).get("/api/secretcheck");
  assert.strictEqual(res.status, 503);
  assert.strictEqual(res.body.secretLoaded, false);
});
