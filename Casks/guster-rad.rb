cask "guster-rad" do
  version "0.1.0-beta"
  sha256 "873e3cbbeafe3c5081f97df24dea1947384f95bfc752b5266e256d1402ff3a72"

  url "https://github.com/ckesselh/gusterath-download/releases/download/v#{version}/GusterRad-v#{version}-macos-universal.zip"
  name "Guster-Rad"
  desc "Open-World-Spiel in Gusterath an der Ruwer, auf Deutsch"
  homepage "https://github.com/ckesselh/gusterath-download"

  # The beta releases are pre-releases, which the strategy leaves out by itself.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-beta)$/i)
    strategy :github_releases do |json, regex|
      json.reject { |release| release["draft"] }.filter_map { |release| release["tag_name"][regex, 1] }
    end
  end

  depends_on cask: "ckesselh/tap/guster-rad-daten"
  depends_on macos: :ventura

  app "Guster-Rad.app"

  # Ad-hoc signed, not notarized, so Gatekeeper would stop the app after every install and
  # upgrade. Lifting the quarantine for this one app is not Homebrew's recommended way (that is
  # notarization); it stays until the app is notarized. The sha256 above pins the zip.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Guster-Rad.app"]
  end

  zap trash: [
    "~/Library/Application Support/Godot/app_userdata/Guster-Rad",
    "~/Library/Saved Application State/de.mucha-productions.gusterrad.savedState",
  ]

  caveats <<~EOS
    Die App ist nicht von Apple notarisiert. Damit sie ohne Freigabe in den
    Systemeinstellungen startet, entfernt der Cask nach Installation und Update
    die Quarantäne-Markierung von macOS, nur für diese App. Das ist nicht der
    von Homebrew empfohlene Weg.

    Das Spiel braucht die Kartendaten aus dem Cask guster-rad-daten. Wer nur ein
    einzelnes Paket aktualisiert, nennt beide:
      brew upgrade --cask guster-rad guster-rad-daten
  EOS
end
