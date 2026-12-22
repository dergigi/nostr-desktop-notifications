const assert = require("node:assert/strict")
const fs = require("node:fs")
const vm = require("node:vm")
const catalog = {}
vm.runInNewContext(fs.readFileSync(__dirname + "/ClientIcons.js", "utf8").replace(/^\.pragma library/, ""), catalog)

assert.equal(catalog.icons.length, 31)
assert.equal(new Set(catalog.icons.map(icon => icon.id)).size, catalog.icons.length)
for (const icon of catalog.icons) {
  assert.equal(catalog.fromState({ barIcon: icon.id }), icon.id)
  assert.match(icon.file, /^icons\/(clients\/)?[a-z_]+\.(svg|png)$/)
  assert.ok(fs.statSync(__dirname + "/" + icon.file).size > 0)
  if (icon.file.startsWith("icons/clients/"))
    assert.ok(fs.statSync(__dirname + "/icons/notices/" + icon.id + ".txt").size > 0)
}
for (const barIcon of ["fountain", "halo", "shosho"]) {
  assert.equal(catalog.fromState({ barIcon }), "feather")
  assert.equal(catalog.resolve(barIcon).file, "icons/feather.svg")
  assert.ok(!fs.existsSync(__dirname + "/icons/clients/" + barIcon + ".png"))
}
assert.equal(catalog.fromState({}), "feather")
assert.equal(catalog.fromState({ genericIcon: true }), "nostr")
assert.equal(catalog.fromState({ genericIcon: false }), "feather")
assert.equal(catalog.fromState({ barIcon: "damus", genericIcon: true }), "damus")
for (const barIcon of ["../icon.png", "__proto__", "https://example.org/a.png", ["iris"], null])
  assert.equal(catalog.fromState({ barIcon }), "feather")
