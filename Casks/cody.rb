cask "cody" do
  version "0.4.0"
  sha256 "8ed3fdd6605707e19c8235e805d6d54e57e046050b75b419af4e76735333ef5b"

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
