cask "cody" do
  version "0.1.1"
  sha256 "a807e528b1d511ac1cdf1f16a7b7042d3d897215a5b797e0cc3e37ce91ee8108"

  url "https://github.com/ASCtheone/homebrew-cody/releases/download/v#{version}/cody-#{version}-arm64.zip"
  name "cødy"
  desc "Native code editor with built-in AI agents"
  homepage "https://github.com/ASCtheone/homebrew-cody"

  depends_on arch: :arm64
  depends_on :macos

  app "cødy.app"
  binary "#{appdir}/cødy.app/Contents/MacOS/cody"

  # Not notarized yet: clear the quarantine flag so macOS opens the ad-hoc-signed app.
  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/cødy.app"],
                          writable_paths: ["{{appdir}}/cødy.app"]
  end

  zap trash: "~/Library/Application Support/cody"
end
