cask "phasm" do
  arch arm: "arm64"

  version "0.4.17"
  sha256 "ffc456b971f808065a6b63746bdf6b1c2fd8cbd5772f93c42479816346a5b1fb"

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
