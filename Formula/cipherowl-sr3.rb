class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.30.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.30.0/cipherowl-sr3-darwin-arm64"
      sha256 "23609267ca72aa9a3fda97c8b1db90d66582d5e3af9a9e884c08337b4ace0288"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.30.0/cipherowl-sr3-darwin-amd64"
      sha256 "e55dcf2ec8165f215cfa1ce9a465263e4f078233996245164ab9d54454670680"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.30.0/cipherowl-sr3-linux-arm64"
      sha256 "b0fd25f276758fe05d54741d001c9504212ff51d4331b8b68451fffd1a470f83"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.30.0/cipherowl-sr3-linux-amd64"
      sha256 "61e717333763521bd7e79ffc413e59003cce7b633b7d0d1fc6671e71033209d1"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
