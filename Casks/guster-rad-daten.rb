cask "guster-rad-daten" do
  version "0.2.3-beta"
  sha256 "cceba7a66589d6ff31261c66a386d9f5d627b717800b2fab0cda2e2227e964fd"

  url "https://github.com/ckesselh/gusterath-download/releases/download/v#{version}/GusterRad-v#{version}-daten.pck"
  name "Guster-Rad: Kartendaten"
  desc "Kartendaten für das Spiel Guster-Rad"
  homepage "https://github.com/ckesselh/gusterath-download"

  # The version is that of the map data. A release of the game may go on with the data of an
  # earlier one, so only releases that bring a data file count. The beta releases are pre-releases,
  # which the strategy leaves out by itself.
  livecheck do
    url :url
    regex(/^GusterRad[._-]v(\d+(?:\.\d+)+-beta)[._-]daten\.pck$/i)
    strategy :github_releases do |json, regex|
      json.reject { |release| release["draft"] }.flat_map do |release|
        release["assets"].filter_map { |asset| asset["name"][regex, 1] }
      end
    end
  end

  depends_on macos: :ventura
  container type: :naked

  # The folder where the game looks for its map data. Saved games and settings lie elsewhere
  # (see the zap stanza of guster-rad), so removing this cask never touches them.
  artifact "GusterRad-v#{version}-daten.pck",
           target: "~/Library/Application Support/Guster-Rad/GusterRad-v#{version}-daten.pck"

  # Only when it is empty.
  zap rmdir: "~/Library/Application Support/Guster-Rad"
end
