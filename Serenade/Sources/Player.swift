import AVFoundation
import MediaPlayer

/// Pemutar audio minimal berbasis AVPlayer.
/// Catatan: ekstraktor YouTube (NewPipeExtractor) berbasis JVM — TIDAK bisa
/// dipakai di iOS. Skeleton ini memutar URL media langsung; resolver stream
/// harus dibuat ulang (backend sendiri) sebelum fitur setara Android tercapai.
@MainActor
final class Player: ObservableObject {
    @Published private(set) var isPlaying = false
    @Published private(set) var title = "Belum ada lagu diputar"

    private let player = AVPlayer()

    init() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default)
        try? session.setActive(true)
    }

    func play(url: URL) {
        let item = AVPlayerItem(url: url)
        player.replaceCurrentItem(with: item)
        player.play()
        isPlaying = true
        title = url.lastPathComponent.isEmpty ? url.absoluteString : url.lastPathComponent
    }

    func toggle() {
        if player.timeControlStatus == .playing {
            player.pause()
            isPlaying = false
        } else {
            player.play()
            isPlaying = true
        }
    }
}
