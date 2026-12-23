class AgentSupervisorAT042 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.4.2/agent-supervisor-macos-arm64.zip"
  sha256 "398b0b9d03b8402c18adc1274666aff4047e8ff34bd8d8b07235c3ba3919199a"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
