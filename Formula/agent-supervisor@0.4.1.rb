class AgentSupervisorAT041 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.4.1/agent-supervisor-macos-arm64.zip"
  sha256 "162177e778d3574ffe1520b08188b32909dc920ab47ad81177e3772e004c5367"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
