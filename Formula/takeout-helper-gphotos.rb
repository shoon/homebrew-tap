class TakeoutHelperGphotos < Formula
  desc "Organize Google Photos Takeout archives"
  homepage "https://github.com/shoon/takeout-helper-gphotos"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.5/takeout-helper-gphotos-v0.1.5-macos-arm64.tar.gz"
      sha256 "e011fceaf1defc946b5c7d50fe3e911d21abb8c6c746c1e66b5fd1223997452a"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.5/takeout-helper-gphotos-v0.1.5-macos-x64.tar.gz"
      sha256 "9ddbfd0d3f395c4ffa845e71419ceaf12a481e807fdcd4ee69c762c55a302304"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.5/takeout-helper-gphotos-v0.1.5-linux-arm64.tar.gz"
      sha256 "35123dba77263eae27adb68bdcf8682578273728ba1cf80250cbc96db07bf272"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.5/takeout-helper-gphotos-v0.1.5-linux-x64.tar.gz"
      sha256 "3707f998dc038974841bf070056ddbc727ff25138521e26b053646f3b0fe394f"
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
