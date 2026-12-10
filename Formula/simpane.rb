class Simpane < Formula
  desc "iOS Simulator in a Ghostty pane: live touch, scroll, keys and recording"
  homepage "https://simpane.garume.work"
  url "https://github.com/Garume/simpane/releases/download/v0.2.2/simpane-0.2.2-macos-arm64.tar.gz"
  sha256 "b90cc2d2ffad3fd7638ce19b4e925c25084c5c0f05cda32b1562bcd8d5617f78"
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
