import QtTest
import "../Nostr.js" as Nostr

TestCase {
  name: "RelayData"

  function event(i) {
    return { id: String(i), pubkey: "alice", kind: 1, created_at: i, tags: [], content: "Hi" }
  }

  function test_feedLimit() {
    let rows = []
    for (let i = 0; i < 200; ++i) rows = Nostr.insertNotification(rows, event(i), "me").rows
    compare(rows.length, 100)
    compare(rows[0].id, "199")
    compare(rows[99].id, "100")
    compare(Nostr.insertNotification(rows, event(153), "me"), null)
    compare(Nostr.insertNotification(rows, event(99), "me"), null)
    const late = Nostr.insertNotification(rows, event(150.5), "me")
    compare(late.rows[49].id, "150.5")
    compare(late.rows[99].id, "101")
    compare(rows[99].id, "100")
  }

  function test_cacheLifetime() {
    const rows = [{author: "alice", refId: "a"}, {author: "alice", refId: "a"},
                  {author: "bob", refId: ""}]
    const targets = Nostr.feedTargets(rows, "me")
    compare(Array.from(targets.authors), ["me", "alice", "bob"])
    compare(Array.from(targets.parents), ["a"])
    const events = { a: 1, b: 2 }
    const kept = Nostr.pruneCache(events, targets.parents)
    compare(kept, { a: 1 })
    verify(Nostr.pruneCache(kept, targets.parents) === kept)
    compare(Nostr.pruneCache(kept, Nostr.feedTargets([], "me").parents), {})
  }
}
