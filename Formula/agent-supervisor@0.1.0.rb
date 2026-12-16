class AgentSupervisorAT010 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.1.0/agent-supervisor-macos-arm64.zip"
  version "0.1.0"
  sha256 "4584ca35330a5b0b0ad971fa5c327df037de1f7beaa82930f409dad6af8e519f"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
