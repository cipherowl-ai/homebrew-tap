class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.28.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.28.0/cipherowl-sr3-darwin-arm64"
      sha256 "fefa42e2619b981976847ecc0a5de5ab447f602ea621ff1c10faac99747c286f"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.28.0/cipherowl-sr3-darwin-amd64"
      sha256 "4ef57966f1b4fd1138ace1cb7a03438a42472bd81a93998ed03ee4dc806e10d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.28.0/cipherowl-sr3-linux-arm64"
      sha256 "e807a39a4b3974d6e986571531e0888c5ee02bb6010335837effe2752dcc92aa"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.28.0/cipherowl-sr3-linux-amd64"
      sha256 "a0d1903c2002baaf80b6f8659f096932cfd9109b809c9bda08c5cd7cc8891fb8"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
