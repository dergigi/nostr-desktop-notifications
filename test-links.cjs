const assert = require("node:assert/strict")
const fs = require("node:fs")
const vm = require("node:vm")
const Nostr = {}
vm.runInNewContext(fs.readFileSync(__dirname + "/Nostr.js", "utf8").replace(/^\.pragma library/, ""), Nostr)
const qml = fs.readFileSync(__dirname + "/NostrClient.qml", "utf8")
const root = { clientName: "native", fetchedEvents: {} }
const url = vm.runInNewContext("(" + qml.match(/function notificationUrl\(n\) \{[\s\S]*?\n  \}/)[0] + ")", { root, Nostr })
const id = "11".repeat(32), parent = "22".repeat(32), author = "33".repeat(32)
const n = { id, author, kind: 1, relay: "wss://example.org", refId: parent }
assert.ok(Nostr.clientOptions().some(o => o.value === "native"))
assert.ok(Nostr.isValidClientName("native"))
const pointer = Nostr.nevent(id, { relays: [n.relay], authorHex: author, kind: 1 })
for (const type of ["reply", "mention"])
  assert.equal(url({ ...n, type }), "nostr:" + pointer)
for (const type of ["reaction", "repost", "zap"])
  assert.equal(url({ ...n, type }), "nostr:" + Nostr.nevent(parent, { relays: [n.relay] }))
assert.equal(Nostr.eventUrl("native", "invalid"), "")
root.clientName = "primal"
assert.equal(url({ ...n, type: "reply" }), "https://primal.net/e/" + pointer)
