class FvSshUnlock < Formula
  desc "Monitor and unlock FileVault-protected Macs over SSH"
  homepage "https://github.com/shoon/fv-ssh-unlock"
  url "https://github.com/shoon/fv-ssh-unlock/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "90621423086117869430cbc066dbbcdc4bce11ab6e23b4acdfd76c2f8cf4d18f"
  license "Apache-2.0"
  head "https://github.com/shoon/fv-ssh-unlock.git", branch: "main"

  bottle do
    root_url "https://github.com/shoon/homebrew-tap/releases/download/fv-ssh-unlock-0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b3fe13048c5e9db89cde65241f22d12c2556200ed57d15dd7eb89e720941a62f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "48a86b7cb602ae6ecc904c63a0016c358abec4dc0f302a4a36f2531f9864d43d"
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
