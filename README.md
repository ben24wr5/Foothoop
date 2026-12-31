# Foothoop

Flick a football into a basketball hoop. Made for iPhone Duo, with an iOS 6 look.

- Play solo against a 45 second clock, or two players split screen on the open display.
- Fold or unfold mid-game and the court resizes.
- Works offline, with haptics.

## Get the IPA

Download `Foothoop.ipa` from [Releases](../../releases/latest). GitHub builds a new one on every push to `main`.

You don't need Xcode: GitHub does the building. The IPA is **unsigned**, so an iPhone won't install it as it is. Open it in **Sideloadly** or **AltStore** on a computer and sign in with your own Apple ID to install it. With a free Apple ID the app stops opening after 7 days, until you install it again.

Needs iOS 17 or later.

## Code

- `Foothoop/Web/index.html`: the whole game
- `Foothoop/Web/three.min.js`: three.js r160 (MIT licence)
- `Foothoop/FoothoopApp.swift`: the app around it
