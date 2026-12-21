class AgentSupervisorAT040 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.4.0/agent-supervisor-macos-arm64.zip"
  sha256 "2ccb3c945ff359a2770f4ade276563f87b1a9d07236654d1874df2420f1fa6a5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
