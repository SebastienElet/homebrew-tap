class Assertledger < Formula
  desc "Deterministic regression test qualification and replayable evidence CLI"
  homepage "https://github.com/hoklims/assertledger"
  url "https://github.com/hoklims/assertledger/releases/download/v3.18.0/assertledger-v3.18.0-aarch64-apple-darwin.tar.gz"
  sha256 "d2ca3c509c0fd32c95464e16f63823b8706dcca66b49b84b7e49d64aaadf645b"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "assertledger"
  end

  test do
    assert_match "assertledger #{version}", shell_output("#{bin}/assertledger version")
  end
end
