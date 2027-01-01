class HerdrCockpit < Formula
  desc "Tickets, reviews and Herdr Core agent supervision for Herdr App"
  homepage "https://github.com/SebastienElet/herdr-cockpit"
  url "https://github.com/SebastienElet/herdr-cockpit/releases/download/v0.3.1/herdr-cockpit-macos-arm64.zip"
  sha256 "c7032c0a59a89d1e6ca511548a279b2b45fcd26e2a30daa0928ab39d44b40898"
  license "BSD-2-Clause"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "herdr-cockpit"
    %w[reviews-cli issues-cli cockpit-tick cockpit-config wt].each do |tool|
      bin.install_symlink "herdr-cockpit" => tool
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/herdr-cockpit --version").strip
    assert_match "Usage: cockpit-tick", shell_output("#{bin}/cockpit-tick 2>&1", 2)
    assert_match "Usage: wt", shell_output("#{bin}/wt 2>&1", 2)
  end
end
