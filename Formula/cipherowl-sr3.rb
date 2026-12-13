class CipherowlSr3 < Formula
  desc "CLI for CipherOwl address screening, risk reasoning, and reporting"
  homepage "https://github.com/cipherowl-ai/cipherowl-sr3"
  version "2026.25.0"

  on_macos do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.25.0/cipherowl-sr3-darwin-arm64"
      sha256 "fe36d231565fa25d335a5acc7562292120a381125dfb6d1e188c6e58877f1f54"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.25.0/cipherowl-sr3-darwin-amd64"
      sha256 "112b3429217c02b6858936ea336f4e0666b439070c7a2e51fd7fc23cbe43c918"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.25.0/cipherowl-sr3-linux-arm64"
      sha256 "0c2ba9c58819fe82553091cf708070fb0a9df1171316b59af3c61e31033bbbd4"
    end
    on_intel do
      url "https://github.com/cipherowl-ai/cipherowl-sr3/releases/download/2026.25.0/cipherowl-sr3-linux-amd64"
      sha256 "52a58b592c6d90bf6ec92834885afa0f704ea5171432f8ab5857ce83109c65e2"
    end
  end

  def install
    bin.install Dir["cipherowl-sr3-*"].first => "cipherowl-sr3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cipherowl-sr3 --version")
  end
end
