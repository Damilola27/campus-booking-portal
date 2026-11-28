const router = require("express").Router();
const store = require("../store");

router.get("/", (req, res) => {
  const { resourceId, date } = req.query;
  const parsedDate = new Date(`${date}T00:00:00Z`);
  const isValidDate =
    /^\\d{4}-\\d{2}-\\d{2}$/.test(date || "") &&
    !Number.isNaN(parsedDate.getTime()) &&
    parsedDate.toISOString().slice(0, 10) === date;

  if (!resourceId || !isValidDate) {
    return res.status(400).json({ error: "resourceId and a valid date (YYYY-MM-DD) are required" });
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
