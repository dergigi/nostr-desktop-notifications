.pragma library

// Only these bundled files can be selected by a saved preference.
var icons = [
  { id: "feather", name: "Feather", file: "icons/feather.svg", tint: false },
  { id: "nostr", name: "Nostr", file: "icons/nostr_basic.png", tint: true },
  { id: "amber", name: "Amber", file: "icons/clients/amber.svg", tint: true },
  { id: "amethyst", name: "Amethyst", file: "icons/clients/amethyst.svg", tint: true },
  { id: "ants", name: "Ants", file: "icons/clients/ants.png", tint: false },
  { id: "boris", name: "Boris", file: "icons/clients/boris.png", tint: false },
  { id: "coracle", name: "Coracle", file: "icons/clients/coracle.png", tint: false },
  { id: "damus", name: "Damus", file: "icons/clients/damus.png", tint: false },
  { id: "ditto", name: "Ditto", file: "icons/clients/ditto.png", tint: true },
  { id: "flotilla", name: "Flotilla", file: "icons/clients/flotilla.png", tint: false },
  { id: "fountain", name: "Fountain", file: "icons/clients/fountain.png", tint: false },
  { id: "gossip", name: "Gossip", file: "icons/clients/gossip.png", tint: true },
  { id: "halo", name: "Halo", file: "icons/clients/halo.png", tint: false, monochrome: true },
  { id: "iris", name: "Iris", file: "icons/clients/iris.png", tint: false },
  { id: "jumble", name: "Jumble", file: "icons/clients/jumble.png", tint: false, monochrome: true },
  { id: "lume", name: "Lume", file: "icons/clients/lume.png", tint: false },
  { id: "nos", name: "Nos", file: "icons/clients/nos.png", tint: false },
  { id: "nosotros", name: "Nosotros", file: "icons/clients/nosotros.png", tint: false, monochrome: true },
  { id: "nostr_build", name: "nostr.build", file: "icons/clients/nostr_build.png", tint: true },
  { id: "nostria", name: "Nostria", file: "icons/clients/nostria.png", tint: false },
  { id: "nostrich", name: "Nostrich", file: "icons/clients/nostrich.png", tint: false },
  { id: "nostrudel", name: "noStrudel", file: "icons/clients/nostrudel.png", tint: false },
  { id: "nostter", name: "Nostter", file: "icons/clients/nostter.png", tint: true },
  { id: "nostur", name: "Nostur", file: "icons/clients/nostur.png", tint: true },
  { id: "olas", name: "Olas", file: "icons/clients/olas.png", tint: false },
  { id: "primal", name: "Primal", file: "icons/clients/primal.svg", tint: true },
  { id: "satellite", name: "Satellite", file: "icons/clients/satellite.png", tint: false, monochrome: true },
  { id: "shosho", name: "Shosho", file: "icons/clients/shosho.png", tint: false },
  { id: "snort", name: "Snort", file: "icons/clients/snort.png", tint: false },
  { id: "voyage", name: "Voyage", file: "icons/clients/voyage.png", tint: false },
  { id: "wisp", name: "Wisp", file: "icons/clients/wisp.svg", tint: true },
  { id: "yakihonne", name: "YakiHonne", file: "icons/clients/yakihonne.png", tint: false },
  { id: "zapstream", name: "zap.stream", file: "icons/clients/zapstream.png", tint: false, monochrome: true },
  { id: "zapstore", name: "Zapstore", file: "icons/clients/zapstore.png", tint: true }
]

function resolve(id) {
  return icons.find(function(icon) { return icon.id === id }) || icons[0]
}

function fromState(state) {
  return resolve(state.barIcon || (state.genericIcon === true ? "nostr" : "feather")).id
}
