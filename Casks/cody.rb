cask "cody" do
  version "0.3.0"
  sha256 "65eac7bb95a5c1b03d7cb6dabfbd5e8577c6f8dafa92a9e08bcb68cb978ebe58"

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
