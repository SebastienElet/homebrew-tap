class HerdrCockpit < Formula
  desc "Tickets, reviews and Herdr Core agent supervision for Herdr App"
  homepage "https://github.com/SebastienElet/herdr-cockpit"
  url "https://github.com/SebastienElet/herdr-cockpit/releases/download/v0.3.0/herdr-cockpit-macos-arm64.zip"
  sha256 "d7f72b0e6223a6533a45ff70af843dc641fbd856aadf22e963ab7dd035a29127"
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
