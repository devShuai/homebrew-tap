cask "specus-client" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "f4a9d4e41b658e0fc0a00814a0e8ac2b5f52f8a8414d4740a53ef90c1d35ed19",
         intel: "7c18bae86f19c55507b7844f9a1de92cb5926f3f7d295b4aee79a200939f66a1"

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
