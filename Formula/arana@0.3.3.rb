class AranaAT033 < Formula
  desc "Read-only internet access for AI agents"
  homepage "https://github.com/mevarx/Arana"
  url "https://github.com/mevarx/Arana/releases/download/v0.3.3/arana-macos-arm64.zip"
  version "0.3.3"
  sha256 "709cc30b07334aeaa6fbb212d6a222902ba892252d5b7a60e8a6fc8aac1dbc03"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "arana", "agent-reach"
    pkgshare.install ".agents", ".claude-plugin", ".mcp.json", "mcp.json", "plugin.json", "skills"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY"
  end

  test do
    system bin/"arana", "version"
    system bin/"agent-reach", "version"
  end
end
