const test = require("node:test");
const assert = require("node:assert");
const request = require("supertest");
const app = require("../server");

test("availability requires params", async () => {
  const res = await request(app).get("/api/availability");
  assert.strictEqual(res.status, 400);
});

test("availability rejects impossible calendar dates", async () => {
  const res = await request(app).get("/api/availability?resourceId=room-101&date=2026-02-31");
  assert.strictEqual(res.status, 400);
});

test("availability returns slots", async () => {
  const res = await request(app).get("/api/availability?resourceId=room-101&date=2026-12-01");
  assert.strictEqual(res.status, 200);
  assert.ok(res.body.slots.length > 0);
});

test("resources endpoint lists items", async () => {
  const res = await request(app).get("/api/resources");
  assert.strictEqual(res.status, 200);
  assert.ok(res.body.length >= 4);
});
