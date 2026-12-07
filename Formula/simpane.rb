class Simpane < Formula
  desc "iOS Simulator in a Ghostty pane: live touch, scroll, keys and recording"
  homepage "https://simpane.garume.work"
  url "https://github.com/Garume/simpane/releases/download/v0.2.0/simpane-0.2.0-macos-arm64.tar.gz"
  sha256 "2bff22ead1cc22fe6e9931f70611d88dd30bfb810942471e68a5e79aa581f3b7"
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
