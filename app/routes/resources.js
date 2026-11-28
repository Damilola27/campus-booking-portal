const router = require("express").Router();

const RESOURCES = [
  { id: "room-101", type: "room", name: "Study Room 101" },
  { id: "room-102", type: "room", name: "Study Room 102" },
  { id: "projector-1", type: "equipment", name: "Projector" },
  { id: "laptop-1", type: "equipment", name: "Laptop" },
];

router.get("/", (req, res) => res.json(RESOURCES));

module.exports = router;
