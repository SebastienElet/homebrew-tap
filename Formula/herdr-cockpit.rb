class HerdrCockpit < Formula
  desc "Tickets, reviews and Herdr Core agent supervision for Herdr App"
  homepage "https://github.com/SebastienElet/herdr-cockpit"
  url "https://github.com/SebastienElet/herdr-cockpit/releases/download/v0.3.2/herdr-cockpit-macos-arm64.zip"
  sha256 "cc5b9e70fd3167ab0b4b63e4278033f07f33120b1ecfc7bff613f34b659c536f"
  license "BSD-2-Clause"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "herdr-cockpit"
    %w[reviews-cli issues-cli cockpit-tick cockpit-config wt].each do |tool|
      bin.install_symlink "herdr-cockpit" => tool
    end
    pkgshare.install "mods", "prompts", "launchagent"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/herdr-cockpit --version").strip
    assert_match "Usage: cockpit-tick", shell_output("#{bin}/cockpit-tick 2>&1", 2)
    assert_match "Usage: wt", shell_output("#{bin}/wt 2>&1", 2)

    ENV["HOME"] = testpath
    ENV["XDG_CONFIG_HOME"] = testpath/".config"
    ENV.delete("HERDR_APP_HOME")
    ENV.delete("HERDR_COCKPIT_ASSETS_DIR")

    report = JSON.parse(shell_output("#{bin}/herdr-cockpit install --dry-run --json"))
    assert report["dry_run"]
    assert_equal (pkgshare/"mods/cockpit").realpath.to_s, Pathname(report.dig("mod", "source")).realpath.to_s
    assert_equal (pkgshare/"launchagent/com.sebastienelet.herdr-cockpit.plist").realpath.to_s,
                 Pathname(report.dig("launchagent", "source")).realpath.to_s
    assert_path_exists pkgshare/"prompts/default/ticket.md"
  end
end
