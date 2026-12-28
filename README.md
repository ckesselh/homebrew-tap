# ckesselh/homebrew-tap

Homebrew-Casks von ckesselh.

## Günther die Gurke 2

Auf einem Mac mit Apple Silicon (ab macOS 13):

```sh
brew install --cask ckesselh/tap/guenther-die-gurke-2
```

Neue Versionen holt `brew upgrade`. Die App ist nicht von Apple notarisiert. Damit sie ohne Freigabe in den Systemeinstellungen startet, entfernt der Cask nach Installation und Update die Quarantäne-Markierung von macOS, nur für diese App. Das ist nicht der von Homebrew empfohlene Weg. Wer das nicht möchte, lädt das Disk-Image direkt herunter und gibt die App beim ersten Start frei (Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen“).

`brew uninstall --cask guenther-die-gurke-2` entfernt das Spiel wieder, mit `--zap` auch die Daten, die das Spiel ablegt.

Das Spiel: https://guenther-die-gurke-2.vercel.app · Downloads für Windows, macOS und Linux: https://github.com/ckesselh/guenther-die-gurke-2-download

## Guster-Rad – Ein Dorf am Abgrund

Das Spiel ist eine Beta. Auf einem Mac ab macOS 13, am besten mit Apple-Chip (M1 oder neuer):

```sh
brew install --cask ckesselh/tap/guster-rad
```

Homebrew fragt einmal nach. Mit `y` bestätigt ihr. Die App (`guster-rad`, 1,6 GB) liegt danach in „Programme“. Die Kartendaten (rund 2,9 GB) holt das Spiel beim ersten Start selbst. Reißt die Verbindung ab, macht es beim nächsten Start dort weiter, wo es war.

Neue Versionen holt `brew upgrade`. Habt ihr das Spiel früher installiert, ist das Paket `guster-rad-daten` noch da. Ihr müsst nichts tun: Es stört nicht und wird mit erneuert. Was fehlt, lädt das Spiel nach. Wenn ihr möchtet, könnt ihr es mit `brew uninstall --cask guster-rad-daten` entfernen. Dann holt das Spiel die Kartendaten selbst.

Die App ist nicht von Apple notarisiert. Damit sie ohne Freigabe in den Systemeinstellungen startet, entfernt der Cask nach Installation und Update die Quarantäne-Markierung von macOS, nur für diese App. Das ist nicht der von Homebrew empfohlene Weg. Wer das nicht möchte, lädt die ZIP-Datei direkt herunter und gibt die App beim ersten Start frei (Systemeinstellungen → „Datenschutz & Sicherheit“ → „Dennoch öffnen“).

Auf einem Testrechner von GitHub (Apple-Chip, macOS 26) ließ sich das Spiel mit diesem Befehl installieren und öffnen, fand seine Kartendaten und lief eine kurze Probefahrt durch, aber ohne Bild und Ton. Mit Bild haben wir es auf einem Mac noch nicht gespielt.

Ihr braucht 16 GB Arbeitsspeicher, 32 GB sind besser. Mit 32 GB belegt das Spiel 12 bis 15 GB. Mit 16 GB stellt es sich von selbst sparsamer ein und belegt weniger. Wie viel es genau ist, haben wir auf einem Mac noch nicht gemessen, und selbst gespielt haben wir es dort auch noch nicht. Daneben solltet ihr möglichst wenig anderes laufen lassen.

`brew uninstall --cask guster-rad` entfernt die App. Kartendaten, Spielstände und Einstellungen bleiben erhalten. Die Kartendaten liegen in `~/Library/Application Support/Guster-Rad`. Den Ordner könnt ihr löschen. Mit `--zap` landet alles im Papierkorb, auch die Spielstände.

Downloads für Windows, macOS und Linux: https://github.com/ckesselh/gusterath-download
