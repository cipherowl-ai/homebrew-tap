class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.26.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.26.0/cipherowl-sr3-darwin-arm64"
      sha256 "a381d5f1bd5ee5c948b903ecb0ba80ba3c34377704044f30321e549c9c0b8369"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.26.0/cipherowl-sr3-darwin-amd64"
      sha256 "78be1e23ab3f4435bba5e8bb44c00557a08ebde195d45207a5d45cd42500c63b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.26.0/cipherowl-sr3-linux-arm64"
      sha256 "9a105e9abc3e1f5b3e06566461608b90acae21309306462bee33d750756841d2"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.26.0/cipherowl-sr3-linux-amd64"
      sha256 "db9e4ee52921f41c5442d11f249e9a4f0d17b6c80cf1c5b32b87fabb6938643b"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
