class TakeoutHelperGphotos < Formula
  desc "Organize Google Photos Takeout archives"
  homepage "https://github.com/shoon/takeout-helper-gphotos"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.0/takeout-helper-gphotos-v0.2.0-macos-arm64.tar.gz"
      sha256 "f2dda1c3b70a512879a35100453e53192e470394d98f3d300de855ec751f37a0"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.0/takeout-helper-gphotos-v0.2.0-macos-x64.tar.gz"
      sha256 "eb08087e9212fd51e63c4ae37a07fa0b5e7a396a1ade77426b10914d51742d70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.0/takeout-helper-gphotos-v0.2.0-linux-arm64.tar.gz"
      sha256 "875312f5031b441a3f2b4fc585339a901c263356b7fe0e23766dd864fa956ddd"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.0/takeout-helper-gphotos-v0.2.0-linux-x64.tar.gz"
      sha256 "964f94261d45b109d5f46af7704407f415535aa887a56f20fc32f3e8fbe96b9c"
    end
  end

  def install
    bin.install "takeout-helper-gphotos"
    doc.install "README.md", "CHANGELOG.md", "NOTICE", "SECURITY.md", "THIRD_PARTY_NOTICES.txt", "TRADEMARKS.md"
    doc.install Dir["docs/*.md"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/takeout-helper-gphotos --version")
  end
end
