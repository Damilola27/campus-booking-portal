const router = require("express").Router();
const { getAdminKey } = require("../secrets");

// Proves the app can read its secret. Never returns the secret value itself.
router.get("/", async (req, res) => {
  try {
    const key = await getAdminKey();
    res.json({ secretLoaded: Boolean(key) });
  } catch (err) {
    res.status(503).json({ secretLoaded: false, error: err.name });
  }
});

module.exports = router;
