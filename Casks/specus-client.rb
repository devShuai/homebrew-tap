cask "specus-client" do
  arch arm: "arm64", intel: "x64"

  version "1.2.3"
  sha256 arm:   "9ea8c72c48e54dbc29766451e15894f09804802394cadb0a56ea170f4468404d",
         intel: "23c401a7809e7b5a9f6c65f5de7979ccd8bc069f0f87de48a0af9c4de4974c08"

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
