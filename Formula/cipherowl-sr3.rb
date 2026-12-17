class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.29.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.29.0/cipherowl-sr3-darwin-arm64"
      sha256 "4959302fcb5077d5f70dbe07a73be6cd50c725c61d09d4bc8579a1a754d13c93"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.29.0/cipherowl-sr3-darwin-amd64"
      sha256 "293cf579278351216947648030ed69cdbcffcf395dbfa33960b66e421345e37a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.29.0/cipherowl-sr3-linux-arm64"
      sha256 "9134e6af1766d8586a54db607a23e817ce1383c16618429749389e4e53743c26"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.29.0/cipherowl-sr3-linux-amd64"
      sha256 "c7f5edc5f9cae698954664ad7a3c95df773708b034eaf0972f60195f387cb0a4"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
