cask "specus-client" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "e3d671b1fc9cc6b94a0dba82e22ffa4e9881797feed32ac397e15e11a4b1a497",
         intel: "a3f8a233a35184ce4af5cc7f06cef3c962d6cdb640b7bfdd3414cb3cdb14dee9"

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
