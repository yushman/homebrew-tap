cask "phasm" do
  arch arm: "arm64"

  version "0.4.28"
  sha256 "98b1479b48d4a5a08ca3c828f95b2e59ff59fcf40d2722ff10d3053f1df8b42b"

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
