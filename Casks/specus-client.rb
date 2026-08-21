cask "specus-client" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "b0f3f5bb72975a7b4568a9a2b2bceca60d63b06ee5322fc7162914b9482b6e86",
         intel: "1220eb6bf3f2808fcc20ec58ca7f4b2ca574ea246b02bf81bfcf3c8561d32602"

  url "https://github.com/devShuai/specus/releases/download/v#{version}/specus-client-go-v#{version}-macos-#{arch}.tar.gz"
  name "Specus Client"
  desc "Client for the Specus tunneling service"
  homepage "https://github.com/devShuai/specus"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "specus-client"

  caveats <<~EOS
    Specus Client requires a JSONC configuration file. Start it with:
      specus-client -config /path/to/client.jsonc
  EOS
end
