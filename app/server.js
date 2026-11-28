// Campus Booking Portal
const express = require("express");
const path = require("path");

const app = express();
app.use(express.json());
app.use(express.static(path.join(__dirname, "public")));

// Length of one bookable slot
const SLOT_MINUTES = 60; // 1-hour slots for rooms

app.set("slotMinutes", SLOT_MINUTES);

app.get("/health", (req, res) => res.json({ status: "ok" }));

// Every file in routes/ is mounted automatically at /api/<filename>
app.use("/api", require("./routes"));

module.exports = app;

if (require.main === module) {
  const port = process.env.PORT || 8080;
  app.listen(port, () => console.log(`Listening on ${port}`));
}
