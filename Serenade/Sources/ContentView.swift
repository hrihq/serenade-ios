import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var player: Player
    @State private var urlText = ""

    var body: some View {
        VStack(spacing: 24) {
            Text("Serenade").font(.largeTitle.bold())
            Text(player.title)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            TextField("URL audio (https://…)", text: $urlText)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.URL)

            HStack(spacing: 32) {
                Button {
                    guard let url = URL(string: urlText), url.scheme != nil else { return }
                    player.play(url: url)
                } label: {
                    Image(systemName: "play.circle.fill")
                }
                Button {
                    player.toggle()
                } label: {
                    Image(systemName: player.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                }
            }
            .font(.system(size: 52))
        }
        .padding()
    }
}
