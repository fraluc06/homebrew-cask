cask "spotifast" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.18.0"
  sha256 arm:          "4b4709516c6fe826c96a4d38fd5518a15eae8956882a72b976c3215caf1d9123",
         intel:        "4b4709516c6fe826c96a4d38fd5518a15eae8956882a72b976c3215caf1d9123",
         arm64_linux:  "daf232a119069bc75eb47465c9f73da34ac6574dc57b25a6806dd98a16c3b3a4",
         x86_64_linux: "507f6b01b5347aab03c11b6173654145e6910fe86244337edbd257128c0234ab"

  on_macos do
    url "https://github.com/crmne/spotifast/releases/download/v#{version}/spotifast-v#{version}-macos-universal.dmg"

    app "Spotifast.app"

    zap trash: [
      "~/Library/Application Support/me.paolino.spotifast",
      "~/Library/Application Support/spotifast",
      "~/Library/Caches/me.paolino.spotifast",
    ]
  end
  on_linux do
    url "https://github.com/crmne/spotifast/releases/download/v#{version}/spotifast-#{version}-#{arch}.AppImage"

    app_image "spotifast-#{version}-#{arch}.AppImage", target: "Spotifast.AppImage"

    zap trash: [
      "~/.cache/spotifast",
      "~/.config/spotifast",
      "~/.local/state/spotifast",
    ]
  end

  name "Spotifast"
  desc "Spotify client"
  homepage "https://spotifast.rocks/"
end
