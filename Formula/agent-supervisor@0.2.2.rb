class AgentSupervisorAT022 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.2.2/agent-supervisor-macos-arm64.zip"
  sha256 "60d162088c5445de42b5539f4ed4c92dc033767f1ef260e503d3e89d764c4e17"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
