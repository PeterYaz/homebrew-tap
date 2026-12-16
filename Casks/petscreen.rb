cask "petscreen" do
  version "1.1"
  sha256 "a5752c5e2d0d6f81fe99f0839a7878b7409fef2b61d7f5272fc55a5be941a020"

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
