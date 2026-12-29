class Keyq < Formula
  desc "Locks command-line logins behind Touch ID"
  homepage "https://github.com/TheMoenix/keyq"
  url "https://github.com/TheMoenix/keyq/releases/download/v0.1.1/keyq-0.1.1.tar.gz"
  sha256 "dd64556f41dc986e7250185aa17cca61b55db1741ca8de86f8ccf28a63b52932"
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
