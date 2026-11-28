const router = require("express").Router();
const store = require("../store");

router.get("/", (req, res) => {
  const { resourceId, date } = req.query;
  if (!resourceId || !/^\d{4}-\d{2}-\d{2}$/.test(date || "")) {
    return res.status(400).json({ error: "resourceId and date (YYYY-MM-DD) are required" });
  }
  const slotMinutes = req.app.get("slotMinutes");
  const slots = [];
  for (let m = 8 * 60; m < 20 * 60; m += slotMinutes) {
    const hh = String(Math.floor(m / 60)).padStart(2, "0");
    const mm = String(m % 60).padStart(2, "0");
    const slotStart = `${date}T${hh}:${mm}`;
    if (!store.has(resourceId, slotStart)) slots.push(slotStart);
  }
  res.json({ resourceId, date, slots });
});

module.exports = router;
