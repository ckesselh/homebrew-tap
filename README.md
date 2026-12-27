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
brew install --cask ckesselh/tap/guster-rad-daten ckesselh/tap/guster-rad
```

Das Spiel besteht aus zwei Paketen, und der Befehl nennt beide: die Kartendaten (`guster-rad-daten`, 2,0 GB) und die App (`guster-rad`, 2,1 GB). Homebrew installiert aus einem fremden Tap nur, was ausdrücklich genannt ist, und fragt vorher bei jedem der beiden nach; `y` bestätigt. Die App liegt danach in „Programme“, die Kartendaten in `~/Library/Application Support/Guster-Rad`. Wer die beiden Dateien schon von Hand dorthin gelegt hat, hängt `--adopt` an den Befehl an.

Neue Versionen holt `brew upgrade`, die Kartendaten nur dann, wenn sie sich geändert haben. Wer nur das Spiel aktualisieren möchte, holt am besten zuerst die Kartendaten und dann die App mit `brew upgrade --cask guster-rad-daten && brew upgrade --cask guster-rad`. Passen App und Kartendaten nicht zusammen, sagt das Spiel beim Start, welche Datei es braucht. Wer danach Platz schaffen möchte, löscht mit `brew cleanup --prune=all guster-rad guster-rad-daten` die Downloads beider Pakete aus dem Zwischenspeicher von Homebrew.

Die App ist nicht von Apple notarisiert. Damit sie ohne Freigabe in den Systemeinstellungen startet, entfernt der Cask nach Installation und Update die Quarantäne-Markierung von macOS, nur für diese App. Das ist nicht der von Homebrew empfohlene Weg. Wer das nicht möchte, lädt die beiden Dateien direkt herunter und gibt die App beim ersten Start frei (Systemeinstellungen → „Datenschutz & Sicherheit“ → „Dennoch öffnen“).

Auf einem Testrechner von GitHub (Apple-Chip, macOS 26) ließ sich das Spiel mit diesem Befehl installieren und öffnen, fand seine Kartendaten und lief eine kurze Probefahrt durch, aber ohne Bild und Ton. Mit Bild haben wir es auf einem Mac noch nicht gespielt.

Ihr braucht 16 GB Arbeitsspeicher, 32 GB sind besser. Mit 32 GB belegt das Spiel 12 bis 15 GB. Mit 16 GB stellt es sich von selbst sparsamer ein und belegt weniger. Wie viel es genau ist, haben wir auf einem Mac noch nicht gemessen, und selbst gespielt haben wir es dort auch noch nicht. Daneben solltet ihr möglichst wenig anderes laufen lassen.

`brew uninstall --cask guster-rad guster-rad-daten` entfernt App und Kartendaten. Spielstände und Einstellungen bleiben. Mit `--zap` kommen auch sie in den Papierkorb.

Downloads für Windows, macOS und Linux: https://github.com/ckesselh/gusterath-download
