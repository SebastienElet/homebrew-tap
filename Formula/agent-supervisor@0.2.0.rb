class AgentSupervisorAT020 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.2.0/agent-supervisor-macos-arm64.zip"
  version "0.2.0"
  sha256 "e20b82466360972aad4169f14c4ee35b74c1ddcff2a4352766d5892bee5fb2b6"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
