const fs = require("fs");
const router = require("express").Router();

for (const f of fs.readdirSync(__dirname)) {
  if (f === "index.js" || !f.endsWith(".js")) continue;
  router.use("/" + f.replace(".js", ""), require("./" + f));
}

module.exports = router;
