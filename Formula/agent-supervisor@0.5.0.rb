class AgentSupervisorAT050 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.5.0/agent-supervisor-macos-arm64.zip"
  sha256 "492f6d7d8507e389225dff615fae8d25b2f130271ee914b5824444b4e623007c"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
