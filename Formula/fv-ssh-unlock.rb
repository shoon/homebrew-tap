class FvSshUnlock < Formula
  desc "Monitor and unlock FileVault-protected Macs over SSH"
  homepage "https://github.com/shoon/fv-ssh-unlock"
  url "https://github.com/shoon/fv-ssh-unlock/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "c936bf71fe771715c10d4f8f8116b2a84f60f63ac143bbe02378dde4e2530c90"
  license "Apache-2.0"
  head "https://github.com/shoon/fv-ssh-unlock.git", branch: "main"

  bottle do
    root_url "https://github.com/shoon/homebrew-tap/releases/download/fv-ssh-unlock-0.3.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e92c7d66ce33b0450fb5098aebe8a910b9199a6200109511ed177a73625bcad6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0caf049f9cf92b5a1850709ea549a41cef2c1ef5edbfc6138532d5527821d893"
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
