cask "specus-client" do
  arch arm: "arm64", intel: "x64"

  version "1.2.6"
  sha256 arm:   "fade9baa21bd672e9a82c09915c0c2f1634763bf73eb66a3c648f8e0d8a6a36e",
         intel: "cb1c07171f21831de329be232cd6547ddfeefe9190037669b98461cfd9463c5d"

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
    Open the local configuration and connection workspace:
      specus-client ui --config /path/to/client.jsonc
    A missing config can be created in the page. Saving does not automatically connect.
    Only 127.0.0.1 is used; authorize with the one-time code printed in the terminal.
    Add --no-open for manual browser access. Closing the browser keeps the tunnel running;
    Ctrl+C in the management terminal disconnects its owned tunnel and exits.
    For pure CLI operation:
      specus-client --config /path/to/client.jsonc
  EOS
end
