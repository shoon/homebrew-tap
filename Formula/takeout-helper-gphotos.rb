class TakeoutHelperGphotos < Formula
  desc "Organize Google Photos Takeout archives"
  homepage "https://github.com/shoon/takeout-helper-gphotos"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.6/takeout-helper-gphotos-v0.1.6-macos-arm64.tar.gz"
      sha256 "a470701ff808abf10b97b101414567962adc51a9a844c72b77962351a53448f4"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.6/takeout-helper-gphotos-v0.1.6-macos-x64.tar.gz"
      sha256 "bfb3f5e07dcdb5babe05df37e3a4769a509768134e1fecfbf31e5e56f9b7e106"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.6/takeout-helper-gphotos-v0.1.6-linux-arm64.tar.gz"
      sha256 "8ad44cbd3ce182196e8a0beab446a5b1edf60c4a8a997d9214f0b0b5f14bd0ec"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.1.6/takeout-helper-gphotos-v0.1.6-linux-x64.tar.gz"
      sha256 "319b2caaca12828a8951f1c83bcf76ee6dd3d88d3ab604c68cb280b07d964c15"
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
