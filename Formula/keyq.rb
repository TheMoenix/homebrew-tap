class Keyq < Formula
  desc "Locks command-line logins behind Touch ID"
  homepage "https://github.com/TheMoenix/keyq"
  url "https://github.com/TheMoenix/keyq/releases/download/v0.1.0/keyq-0.1.0.tar.gz"
  sha256 "c3d1592b1fb302d7426b7f2fe686a6c94c14aed9c09ee70b2932951130f77d0e"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "keyq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyq --version")
  end
end
