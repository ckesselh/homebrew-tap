cask "guster-rad" do
  version "0.2.3-beta"
  sha256 "f044f8b2d714b5300487a88030b44beb865a8ed1c6644a96407445155b69ab07"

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
        "~/Library/Application Support/Guster-Rad/geladen",
        "~/Library/Saved Application State/de.mucha-productions.gusterrad.savedState",
      ],
      rmdir: "~/Library/Application Support/Guster-Rad"

  caveats <<~EOS
    Die App ist nicht von Apple notarisiert. Damit sie ohne Freigabe in den
    Systemeinstellungen startet, entfernt der Cask nach Installation und Update
    die Quarantäne-Markierung von macOS, nur für diese App. Das ist nicht der
    von Homebrew empfohlene Weg.

    Die Kartendaten (rund 2,9 GB) holt das Spiel beim ersten Start selbst.
    Das alte Paket guster-rad-daten braucht ihr nicht mehr.
  EOS
end
