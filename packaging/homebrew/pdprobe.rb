class Pdprobe < Formula
  desc "Read USB-C Power Delivery profiles from KM003C and FNB58 meters"
  homepage "https://www.raymonddeoliveira.com/software#pdprobe"
  version "0.3.2"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.2/pdprobe-0.3.2-macos-arm64.tar.gz"
    sha256 "9b273164ad090fd7486b8f41ee698680ba98d369cf30b4733e1a5c889f619228"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.2/pdprobe-0.3.2-linux-x86_64.tar.gz"
    sha256 "e793fcac69084e36428ad55dc03beb3db8f9e932d1b55c17603fe1d9c66b919d"
  end

  def install
    bin.install "pdprobe"
    bin.install_symlink "pdprobe" => "pdctl"
    lib.install "libpdprobe.a" if File.exist?("libpdprobe.a")
    include.install Dir["include/*.h"] if Dir.exist?("include")
    (pkgshare/"udev").install "99-pdprobe.rules" if File.exist?("99-pdprobe.rules")
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "pdprobe 0.3.2", shell_output("#{bin}/pdprobe --version")
    assert_match "pdprobe 0.3.2", shell_output("#{bin}/pdctl --version")
    labels = shell_output("#{bin}/pdprobe audit --charger AD652G --at-mv 20000 --json")
    assert_match "\"ceiling_5a_mw\":65000", labels
    assert_match "\"ceiling_5a_mw\":45000", labels
    describe_json = shell_output("#{bin}/pdprobe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"km003c\"", shell_output("#{bin}/pdprobe probe --sim --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/pdprobe trigger --sim --voltage-mv 9000 --dry-run --json")
  end
end
