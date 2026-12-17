cask "cody" do
  version "0.2.0"
  sha256 "aa9d4f587ae132d63d2e32dfc9424455d324b031e373cb2eb5dab2d1ab203623"

  url "https://github.com/ASCtheone/homebrew-cody/releases/download/v#{version}/cody-#{version}-arm64.zip"
  name "cødy"
  desc "Native code editor with built-in AI agents"
  homepage "https://github.com/ASCtheone/homebrew-cody"

  depends_on arch: :arm64
  depends_on :macos

  app "cødy.app"
  binary "#{appdir}/cødy.app/Contents/MacOS/cody"

  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/cødy.app"],
                          writable_paths: ["{{appdir}}/cødy.app"]
  end

  zap trash: "~/Library/Application Support/cody"
end
