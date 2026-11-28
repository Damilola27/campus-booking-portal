const router = require("express").Router();
const store = require("../store");

router.post("/", (req, res) => {
  const { resourceId, slotStart, name } = req.body || {};
  if (!resourceId || !slotStart || !name) {
    return res.status(400).json({ error: "resourceId, slotStart and name are required" });
  }
  if (store.has(resourceId, slotStart)) {
    return res.status(409).json({ error: "Slot already booked" });
  }
  const booking = { resourceId, slotStart, name };
  store.add(booking);
  res.status(201).json(booking);
});

router.get("/", (req, res) => res.json(store.all()));

module.exports = router;
