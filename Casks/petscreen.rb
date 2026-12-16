cask "petscreen" do
  version "1.2"
  sha256 "52dfc3403c80f87f471c5dcface9c671c22d59c8a5fabdf8593cea49705847d1"

  url "https://github.com/PeterYaz/homebrew-tap/releases/download/petscreen-v#{version}/PetScreen.dmg"
  name "PetScreen"
  desc "Screenshot and annotation app"
  homepage "https://github.com/PeterYaz/homebrew-tap"

  depends_on macos: ">= :sonoma"

  app "PetScreen.app"

  # Sans certificat Developer ID, macOS bloquerait l'app téléchargée : on retire la quarantaine.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/PetScreen.app"]
  end

  uninstall quit: "com.peter.petscreen"

  zap trash: [
    "~/Library/Application Support/PetScreen",
    "~/Library/Preferences/com.peter.petscreen.plist",
  ]
end
