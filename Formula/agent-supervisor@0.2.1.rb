class AgentSupervisorAT021 < Formula
  desc "Local deterministic supervisor for coding agents"
  homepage "https://github.com/SebastienElet/agent-supervisor"
  url "https://github.com/SebastienElet/agent-supervisor/releases/download/v0.2.1/agent-supervisor-macos-arm64.zip"
  sha256 "74b9262bb9816741ad3acc0eaa90322aa9dc4deebcafca135e2370bb8614ba3e"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "agent-supervisor"
  end

  test do
    system bin/"agent-supervisor", "--version"
  end
end
