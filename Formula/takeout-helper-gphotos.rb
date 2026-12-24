class TakeoutHelperGphotos < Formula
  desc "Organize Google Photos Takeout archives"
  homepage "https://github.com/shoon/takeout-helper-gphotos"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.1/takeout-helper-gphotos-v0.2.1-macos-arm64.tar.gz"
      sha256 "e42c1ade59284dca5e6e097a7856d35cdd5cc02bbd846f8af268aa0c4c4125be"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.1/takeout-helper-gphotos-v0.2.1-macos-x64.tar.gz"
      sha256 "14c73f74c87aa5a3bdd9da33a57ecdc038bcff10cb6d2ba2baba654885ca25cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.1/takeout-helper-gphotos-v0.2.1-linux-arm64.tar.gz"
      sha256 "5dfd57c46ce8faf4ad7c2cb62ae62ee1c478fdf6ddf8cf2519462e83e4a135f2"
    else
      url "https://github.com/shoon/takeout-helper-gphotos/releases/download/v0.2.1/takeout-helper-gphotos-v0.2.1-linux-x64.tar.gz"
      sha256 "a37b5506333402e43466e16e86027d876118204da46f1822d69c940ff2f0fa70"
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
