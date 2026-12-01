cask "cody" do
  version "0.1.0"
  sha256 "1496765cac5074d694bdf7ab7507dbf90fd12cb07eeb5f3969d070305ebcbb22"

  url "https://github.com/ASCtheone/homebrew-cody/releases/download/v#{version}/cody-#{version}-arm64.zip"
  name "cødy"
  desc "Native code editor with built-in AI agents"
  homepage "https://github.com/ASCtheone/homebrew-cody"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "cødy.app"
  binary "#{appdir}/cødy.app/Contents/MacOS/cody"

  # Not notarized yet: clear the quarantine flag so macOS opens the ad-hoc-signed app.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/cødy.app"]
  end

  zap trash: "~/Library/Application Support/cody"
end
