const test = require("node:test");
const assert = require("node:assert");
const request = require("supertest");
const app = require("../server");

test("overlapping booking returns 409", async () => {
  const b = { resourceId: "room-101", slotStart: "2026-12-01T10:00", name: "Ada" };
  const first = await request(app).post("/api/bookings").send(b);
  assert.strictEqual(first.status, 201);
  const second = await request(app).post("/api/bookings").send(b);
  assert.strictEqual(second.status, 409);
});

test("booking without a name returns 400", async () => {
  const res = await request(app).post("/api/bookings").send({ resourceId: "room-101" });
  assert.strictEqual(res.status, 400);
});
