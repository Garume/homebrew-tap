class Simpane < Formula
  desc "iOS Simulator in a Ghostty pane: live touch, scroll, keys and recording"
  homepage "https://simpane.garume.work"
  url "https://github.com/Garume/simpane/releases/download/v0.2.1/simpane-0.2.1-macos-arm64.tar.gz"
  sha256 "7fc6494b3518ffede502c7ee8cd1c4b3cecce519b74cf13a800e602f68c13bd0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on xcode: "26.0"

  def install
    bin.install "simpane"
    doc.install "NOTICE.md"
  end

  def caveats
    <<~EOS
      simpane draws with the kitty graphics protocol over shared memory, so it needs Ghostty.
      Boot a simulator, then run:
        simpane doctor
        simpane view --split right
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/simpane --version")
  end
end
