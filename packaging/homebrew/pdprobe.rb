class Pdprobe < Formula
  desc "Read USB-C Power Delivery profiles from KM003C and FNB58 meters"
  homepage "https://www.raymonddeoliveira.com/software#pdprobe"
  version "0.3.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.3/pdprobe-0.3.3-macos-arm64.tar.gz"
    sha256 "10e3acc9411a58bdfd17662fd6c6d55fc85ab8d2a49edddbd7d0a7aa77e3bfb9"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.3/pdprobe-0.3.3-linux-x86_64.tar.gz"
    sha256 "51d26ff12107d38ad1b6235ae63b9145d3d8b993a8dda2d6fe5d271f2e16b205"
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
    assert_match "pdprobe 0.3.3", shell_output("#{bin}/pdprobe --version")
    assert_match "pdprobe 0.3.3", shell_output("#{bin}/pdctl --version")
    labels = shell_output("#{bin}/pdprobe audit --charger AD652G --at-mv 20000 --json")
    assert_match "\"ceiling_5a_mw\":65000", labels
    assert_match "\"ceiling_5a_mw\":45000", labels
    describe_json = shell_output("#{bin}/pdprobe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"km003c\"", shell_output("#{bin}/pdprobe probe --sim --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/pdprobe trigger --sim --voltage-mv 9000 --dry-run --json")
  end
end
