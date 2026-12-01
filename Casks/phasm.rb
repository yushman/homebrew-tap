cask "phasm" do
  arch arm: "arm64"

  version "0.4.10"
  sha256 "07c91bebea1afcb58e91e942c156ffd10b54b57ff669ba2c9409bdb728e02f39"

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
