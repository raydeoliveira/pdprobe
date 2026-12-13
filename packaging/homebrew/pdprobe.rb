class Pdprobe < Formula
  desc "Read USB-C Power Delivery profiles from KM003C and FNB58 meters"
  homepage "https://www.raymonddeoliveira.com/software#pdprobe"
  version "0.3.1"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.1/pdprobe-0.3.1-macos-arm64.tar.gz"
    sha256 "2db9a90bbc60022e1b9674f843758552e719b7897f51d263fe74d118201cfce9"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.1/pdprobe-0.3.1-linux-x86_64.tar.gz"
    sha256 "994a2cfafb7d19415a16b8808d9eaa4820b78f3da1d1319d1aa8fdb8cb376f8f"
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
    assert_match "pdprobe 0.3.1", shell_output("#{bin}/pdprobe --version")
    assert_match "pdprobe 0.3.1", shell_output("#{bin}/pdctl --version")
    describe_json = shell_output("#{bin}/pdprobe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"km003c\"", shell_output("#{bin}/pdprobe probe --sim --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/pdprobe trigger --sim --voltage-mv 9000 --dry-run --json")
  end
end
