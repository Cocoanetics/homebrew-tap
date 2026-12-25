class Timeline < Formula
  desc "Render, master and measure audio from a JSON timeline (ClawdCast project.json)"
  homepage "https://github.com/Cocoanetics/SwiftTimeline"
  url "https://github.com/Cocoanetics/SwiftTimeline/archive/refs/tags/1.1.0.tar.gz"
  sha256 "7d9ed1d3ef05d89ee8e56436ffdc81a7b8c5a0238be3d642dda8ed2fe944e79a"
  license "MIT"

  # Package.swift declares swift-tools-version 6.2, which first ships in Xcode 26.
  depends_on xcode: ["26.0", :build]
  depends_on :macos
  depends_on "lame" => :recommended # MP3 output; loaded at run time (LGPL)

  def install
    # The tarball has no git history for `git describe`; the build plugin reads .version.
    File.write(".version", version)

    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "timeline"
    bin.install ".build/release/timeline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/timeline --version")
    (testpath/"project.json").write('{"master":{"volume":1.0},"tracks":[]}')
    system bin/"timeline", "chapters", testpath/"project.json", "--format", "txt"
  end
end
