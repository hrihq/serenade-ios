# serenade-ios

Skeleton SwiftUI untuk Serenade di iPhone. Belum port dari Android — proyek baru.

## Status
- Playback `AVPlayer` + `AVAudioSession` (kategori `.playback`, background audio).
- UI minimal: input URL media langsung + play/pause.
- **Belum ada** ekstraktor stream (NewPipeExtractor berbasis JVM → tidak bisa di iOS).
  Butuh backend/resolver sendiri untuk fitur setara Android.

## Build
Hanya di macOS + Xcode. Di CI (GitHub Actions `macos-14`) lewat `.github/workflows/build.yml`:
menghasilkan `serenade-ios-unsigned.ipa` sebagai artifact (unsigned).

Bikin proyek Xcode:
```
brew install xcodegen
xcodegen generate
open Serenade.xcodeproj
```

## Distribusi
`.ipa` unsigned hanya bisa sideload (AltStore/Sideloadly). App Store butuh Apple
Developer Program ($99/th) + signing certs, dan review menolak app ekstraktor YouTube.
