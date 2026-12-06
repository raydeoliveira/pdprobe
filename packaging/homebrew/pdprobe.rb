class Pdprobe < Formula
  desc "Read USB-C Power Delivery profiles from KM003C and FNB58 meters"
  homepage "https://www.raymonddeoliveira.com/software#pdprobe"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.0/pdprobe-0.3.0-macos-arm64.tar.gz"
    sha256 "92d6d7cebe1f778009c2a37080d3964a534667b2a864c1d9efa03a8dd9c1e18c"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.0/pdprobe-0.3.0-linux-x86_64.tar.gz"
    sha256 "89a0c314b85eadecce7efddc388bb4e5c7c7afdbe812b37794f4c704176e0def"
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
    assert_match "pdprobe 0.3.0", shell_output("#{bin}/pdprobe --version")
    assert_match "pdprobe 0.3.0", shell_output("#{bin}/pdctl --version")
    describe_json = shell_output("#{bin}/pdprobe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"km003c\"", shell_output("#{bin}/pdprobe probe --sim --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/pdprobe trigger --sim --voltage-mv 9000 --dry-run --json")
  end
end
