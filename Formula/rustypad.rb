# RustyPad: turn an iPad into a portrait extended screen for your Mac, over Wi-Fi.
# Built from source on your Mac, so macOS shows no "unidentified developer" warning.
class Rustypad < Formula
  desc "Use an iPad as a portrait extended screen for your Mac over Wi-Fi"
  homepage "https://github.com/noxforged/rustypad"
  url "https://github.com/noxforged/rustypad/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "51639f42e981f9164dae7e5b6afe494c321cf56e35b8f49a78227c9614c0823e"
  license "MIT"
  head "https://github.com/noxforged/rustypad.git", branch: "main"

  depends_on "rust" => :build
  depends_on arch: :arm64
  # The build needs the macOS 26 SDK (Xcode 26 or its Command Line Tools), which needs macOS 15.6 or later.
  depends_on macos: :sequoia

  def install
    # The screencapturekit/apple-cf crates run `swift build`, and SwiftPM's own
    # sandbox can't start inside Homebrew's build sandbox. Pass --disable-sandbox.
    wrap = buildpath/"swift-wrap"
    wrap.mkpath
    (wrap/"swift").write <<~SH
      #!/bin/bash
      if [ "$1" = build ]; then shift; exec /usr/bin/swift build --disable-sandbox "$@"; fi
      exec /usr/bin/swift "$@"
    SH
    chmod 0755, wrap/"swift"
    ENV.prepend_path "PATH", wrap

    # make-app.sh wraps target/release/rustypad into the .app, so build in place
    # rather than `cargo install`.
    system "cargo", "build", "--release", "--locked"
    system "bash", "packaging/make-app.sh"
    prefix.install "target/RustyPad.app"
  end

  def caveats
    <<~EOS
      Copy the app to your Applications folder, then open it:
        mkdir -p ~/Applications && cp -R "#{opt_prefix}/RustyPad.app" ~/Applications/ && open ~/Applications/RustyPad.app

      The first time, macOS asks for Screen Recording (needed) and Accessibility
      (optional: keeps the Dock on your Mac, and Mac-only screenshots).
      After `brew upgrade rustypad`, copy it again; macOS may ask for the
      permissions again because the app is signed locally.
    EOS
  end

  test do
    assert_path_exists prefix/"RustyPad.app/Contents/MacOS/rustypad"
    system "codesign", "--verify", prefix/"RustyPad.app"
  end
end
