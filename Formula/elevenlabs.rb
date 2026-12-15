class Elevenlabs < Formula
  desc "ElevenLabs text-to-speech, speech-to-text, voices and usage from the command line"
  homepage "https://github.com/Cocoanetics/SwiftElevenLabs"
  url "https://github.com/Cocoanetics/SwiftElevenLabs/archive/refs/tags/1.0.0.tar.gz"
  sha256 "9149cd36cd24234a44231d171e4090fc9b11ffc98b4343a84bb940fc726d69e5"
  license "MIT"

  # Package.swift declares swift-tools-version 6.1 (Xcode 16.3+).
  depends_on xcode: ["16.3", :build]
  depends_on :macos

  def install
    # The tarball has no git history for `git describe`; the build plugin reads .version.
    File.write(".version", version)

    system "swift", "build", "-c", "release", "--disable-sandbox", "--product", "elevenlabs"
    bin.install ".build/release/elevenlabs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/elevenlabs --version")
  end
end
