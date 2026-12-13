class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.24.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.24.0/cipherowl-sr3-darwin-arm64"
      sha256 "dbb93b7e995c225ed55dcb6bcfb7a0580bd0d4a7399779c6c8e6514ada323179"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.24.0/cipherowl-sr3-darwin-amd64"
      sha256 "0ca4d20ceea79ffc076dde44cade48645232380d8c66a5e9af3bc9cf4029b9db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.24.0/cipherowl-sr3-linux-arm64"
      sha256 "2871fd048bd5f3f6486ad88b784e21c7fdeadcd2c1f7eb65b25116ce226d808f"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.24.0/cipherowl-sr3-linux-amd64"
      sha256 "0d0c2b1af9cd220eeb4ed29ca2d41d4818c3ff546c4ea8e8725c4a92d4a892cf"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
