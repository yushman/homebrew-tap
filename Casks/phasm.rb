cask "phasm" do
  arch arm: "arm64"

  version "0.4.29"
  sha256 "b2f7956bacdf3263d0edbb343219927ee59d46ff33dbed04b96f94c21229f947"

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
