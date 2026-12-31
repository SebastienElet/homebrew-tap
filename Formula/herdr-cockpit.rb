class HerdrCockpit < Formula
  desc "Tickets, reviews and Herdr Core agent supervision for Herdr App"
  homepage "https://github.com/SebastienElet/herdr-cockpit"
  url "https://github.com/SebastienElet/herdr-cockpit/releases/download/v0.1.0/herdr-cockpit-macos-arm64.zip"
  sha256 "e273fbe7c97de42541b9031f90517a3a2e12cfdf5b123e5f02b95df81dfe2e78"
  license "BSD-2-Clause"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "herdr-cockpit"
    %w[reviews-cli issues-cli cockpit-tick cockpit-config].each do |tool|
      bin.install_symlink "herdr-cockpit" => tool
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/herdr-cockpit --version").strip
    assert_match "Usage: cockpit-tick", shell_output("#{bin}/cockpit-tick 2>&1", 2)
  end
end
