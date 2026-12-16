class FvSshUnlock < Formula
  desc "Monitor and unlock FileVault-protected Macs over SSH"
  homepage "https://github.com/shoon/fv-ssh-unlock"
  url "https://github.com/shoon/fv-ssh-unlock/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "cbc2a2c43226e6809be103d77506e8f9d26828ed2984c04f5089872f7d9eb55b"
  license "Apache-2.0"
  head "https://github.com/shoon/fv-ssh-unlock.git", branch: "main"

  bottle do
    root_url "https://github.com/shoon/homebrew-tap/releases/download/fv-ssh-unlock-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6dcf0f9d30280242a53ae42844892ebf64f81f5a93c0f324bb7ef22d33ed79e7"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1cce36b62c33a92235dcccf2c02852771e4cd690d80d772da7bf0fdbabf40a46"
  end

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-s -w -buildid= -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, tags: "keyring"),
           "-trimpath", "./cmd/fv-ssh-unlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fv-ssh-unlock --version")
    assert_match '"providers"', shell_output("#{bin}/fv-ssh-unlock credentials providers --json")
  end
end
