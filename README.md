# SoundPlumb Homebrew Tap

Install SoundPlumb CLI on macOS (Apple Silicon and Intel) or Linux x64:

```sh
brew install soundplumb/tap/soundplumb
```

The release formula (`Formula/soundplumb.rb`) updates from `SHA256SUMS.txt` on each tagged release in [soundplumb/soundplumb](https://github.com/soundplumb/soundplumb/releases). macOS binaries are ad-hoc signed, not Apple notarized. If Gatekeeper prompts after a Homebrew install, run `xattr -d com.apple.quarantine "$(which soundplumb)"`.

Documentation: [https://soundplumb.mellowdata.net](https://soundplumb.mellowdata.net)

Support: `hello@mellowdata.net`

SoundPlumb is an unofficial third-party tool and is not affiliated with, endorsed by, or sponsored by Firelight Technologies Pty Ltd or Unity Technologies. FMOD and FMOD Studio are trademarks of Firelight Technologies Pty Ltd. Unity is a trademark or registered trademark of Unity Technologies.
