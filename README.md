# ZenBolts

> **Japanese Hinoki Wood & Urushi Lacquer Physics Screw Puzzle for iPhone & iPad**

Native **SwiftUI + SpriteKit** universal iOS & iPadOS puzzle game (`iOS 16.0+`, Swift 5, zero third-party dependencies, 100% offline-ready, zero ads, zero tracking).

## Highlights

- **Authentic 2D Rigid-Body Wood & Bolt Physics (`SpriteKit`)**:
  - Multi-layer depth collision bitmasks (`zLayer 0–7`) allow overlapping planks to glide across layers while colliding realistically with planks on the same depth.
  - **Solid Brass Bolt Colliders**: Every seated brass bolt carries a physical circular collider (`pegNode`) with clearance-gated activation, so swinging or falling planks collide, bounce, and rest realistically against bolts below instead of clipping through them.
  - Real `SKPhysicsJointPin` hinges lock beams pinned by 2+ bolts, swing freely as gravity-driven pendulums when 1 bolt remains, and tumble off the open bottom once every fastener is released.
  - Dynamic live hole-blocking checks automatically illuminate newly uncovered wooden sockets and trigger an automatic **Deadlock** alert when no legal moves remain.
- **54 Verified Handcrafted Levels Across 6 Chapters + Global UTC Daily Zen**:
  - **Chapter I · Hinoki Courtyard (1–9)**: Layered cypress & cedar beams, Torii frames, plaques, and interlocking L-brackets.
  - **Chapter II · Brass & Key Workshop (10–18)**: Sealed bronze keyhole sockets unlocked by dropping key-inlaid wooden beams.
  - **Chapter III · Kurogane Forge (19–27)**: Heavy forged cast-iron plates (`2.4×` density) with weighty momentum and drill-proof surfaces.
  - **Chapter IV · Winter Frost Sanctuary (28–36)**: Faceted ice-bound bolts whose frost countdown cracks and shatters as planks drop clear.
  - **Chapter V · Master's Crucible (37–45 · Expert)** *(Unlocked Immediately)*: 9–11 layered beams, buried sockets, forged iron cages, chained bronze locks, and Frost-5 bolts with tight 2-slot openings.
  - **Chapter VI · Abyssal Joinery (46–54 · Nightmare)** *(Unlocked Immediately)*: Up to 12 overlapping planks, 18 bolts, 3 sealed locks, Frost-6 ice seals, and 22–30+ minimum moves — all strictly A* solver-proven solvable without boosters (0.0%–3.6% naive player clear rate).
  - **Daily Zen**: Deterministic UTC daily puzzle (`SplitMix64` RNG with exact algebraic reflection & palette harmonization) and streak tracking.
- **Universal iPhone & iPad Adaptive Design**:
  - **iPhone Portrait & iPad Portrait**: Framed 3:4 Hinoki pegboard with crisp top HUD strip and bottom 4-booster dock.
  - **iPad Landscape Workbench**: Two-column studio layout with a full-height pegboard beside a dedicated Inspector panel & 2×2 booster grid, plus multi-column chapter browsers (`4` columns on iPad vs `3` on iPhone) and full Split View / Slide Over orientation support.
- **Tactile Japanese Woodworking Audio & Haptics**:
  - Procedural `AVAudioEngine` sound synthesis (polite `.ambient` session yielding to Apple Music/Podcasts): brass unscrew ratchets, seated wood *thocks*, velocity-scaled *hyoshigi* wood-block clacks, cast-iron clanks, pentatonic *furin/koto* plank-clear chimes, key unlock bells, frost crystal shatters, and optional **Bamboo Garden Breeze** ambient soundscape.
- **4 Lacquered Workshop Boosters & 3 Unlockable Themes**:
  - **Undo**, **Drill Hole**, **Extract Bolt**, and **Smart Hint** — refilled using Zen Coins earned purely through gameplay.
  - Unlockable wood & lacquer workbenches (**Hinoki Studio**, **Kyoto Cedar**, **Midnight Urushi**) earned via campaign stars.

## Automated iOS CI / TestFlight

- GitHub Actions workflow [`.github/workflows/testflight.yml`](.github/workflows/testflight.yml) compiles and archives on `xcode-27` (Universal iPhone + iPad), auto-registers `com.cindy.ZenBolts` via [`scripts/asc_helper.py`](scripts/asc_helper.py), exports via Apple Cloud Signing ([`ExportOptions.plist`](ExportOptions.plist)), and uploads directly to TestFlight.
- **Bundle ID**: `com.cindy.ZenBolts` · **Apple Team ID**: `G52H23284U` · **Targets**: Universal iPhone & iPad (`TARGETED_DEVICE_FAMILY = "1,2"`)

## Interactive Web Preview

Open [`WebPreview/index.html`](WebPreview/index.html) in any modern browser to play **30 levels** (12 classic signature stages + all **18 Expert & Nightmare levels 37–54**) plus Daily Zen with real-time 2D solid-bolt rigid-body physics, deadlock detection, procedural Web Audio chimes, all 4 boosters, and an **iPhone / iPad Workbench** layout switcher.
