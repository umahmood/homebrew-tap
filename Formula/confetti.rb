class Confetti < Formula
  desc "Fire themed confetti from the bottom of your screen"
  homepage "https://github.com/umahmood/confetti"
  url "https://github.com/umahmood/confetti/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "9e276a8a3b2233d5bab4acd4903c003c4ba148d1ca6c013005cf906922b72e7c"
  license "MIT"

  depends_on :macos

  def install
    system "swiftc", "-O", "confetti.swift", "-o", "confetti"
    bin.install "confetti"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/confetti --help")
  end
end
