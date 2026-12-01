cask "phasm" do
  arch arm: "arm64"

  version "0.4.12"
  sha256 "68ed3390d1fd71ddfbc01447e5bf8b4446d401b971d59229a89482a0f7b31811"

  url "https://github.com/yushman/phasm/releases/download/v#{version}/Phasm-#{version}-#{arch}.zip"
  name "Phasm"
  desc "Native macOS developer workspace built around CLI AI agents"
  homepage "https://yushman.github.io/phasm/"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Phasm.app"
  binary "#{appdir}/Phasm.app/Contents/MacOS/phasm"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Phasm.app"]
  end

  zap trash: [
    "~/Library/Application Support/Phasm",
    "~/.config/phasm",
  ]
end
