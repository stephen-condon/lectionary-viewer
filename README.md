# Lectionary Viewer

A personal iPhone app that shows today's place in the Catholic liturgical year and the day's Mass readings, offline.

Scripture text is the World English Bible (Catholic), which is in the public domain. It is not the translation read at Mass in the United States.

This is an unofficial project. It is not affiliated with or endorsed by the United States Conference of Catholic Bishops.

## Development

Needs Xcode 27.2 or later, [SwiftLint](https://github.com/realm/SwiftLint) 0.65.0,
[XcodeGen](https://github.com/yonaskolb/XcodeGen) 2.49.1 and
[xcmutate](https://github.com/RyoHirota68/xcmutate) 0.23.0.

Turn on the git hooks once after cloning:

```sh
git config core.hooksPath .githooks
```

- `scripts/check.sh` (pre-commit): format, lint, unit tests, and at least 85% line coverage of `LectionaryCore/Sources`.
- `scripts/mutate.sh` (pre-push): mutation tests the lines changed since `origin/main`.

The Xcode project is generated, not committed:

```sh
xcodegen generate --spec App/project.yml
open App/Lectionary.xcodeproj
```

To run on a phone, put `DEVELOPMENT_TEAM = <your team ID>` in `App/Local.xcconfig`, which git ignores.
