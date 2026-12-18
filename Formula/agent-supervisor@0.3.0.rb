class AgentSupervisorAT030 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.3.0/agent-supervisor-macos-arm64.zip"
  sha256 "865dec4a371f6a8c176b86448d908c28ae2ad24f3ab6e91bed82ce99d480ca99"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
