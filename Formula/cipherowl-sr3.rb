class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.27.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.27.0/cipherowl-sr3-darwin-arm64"
      sha256 "fd38165fdd6268fe5e1b91ad03da667d4ceaa58bfef270475c3cbc378c142b37"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.27.0/cipherowl-sr3-darwin-amd64"
      sha256 "7d12a86ac930e68975834680cd5a3d8950eeac3791820bb8770d77059e0903cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.27.0/cipherowl-sr3-linux-arm64"
      sha256 "b36b4a2888bfceb5d9b8c71ef6ae7be6742ee5501bacacb0f74836a85a31fb47"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.27.0/cipherowl-sr3-linux-amd64"
      sha256 "7ee9f832f429c305afacace5379f8d9fcde8bb1cbb38b2f7dbf483810951867d"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
