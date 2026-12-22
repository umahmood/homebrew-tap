class Confetti < Formula
  desc "Fire themed confetti from the bottom of your screen"
  homepage "https://github.com/umahmood/confetti"
  url "https://github.com/umahmood/confetti/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c71a0a297237a2a8a2a17101063e4a2571a575dda53dce1248e0f608d226059a"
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
