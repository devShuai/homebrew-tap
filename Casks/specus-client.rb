cask "specus-client" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2"
  sha256 arm:   "3242fae708fcf5dcdac2ced5c338c8bc34cb8b601330612e4dd83dbf4e64faee",
         intel: "17479dfa8f0561ebccb6984fd10899efb016e7314d972fb646032f1204d029ba"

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
