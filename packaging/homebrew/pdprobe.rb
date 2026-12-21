class Pdprobe < Formula
  desc "Compare USB-C cable ratings and read KM003C or FNB58 meter data"
  homepage "https://www.raymonddeoliveira.com/software/pdprobe?src=homebrew"
  version "0.3.4"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.4/pdprobe-0.3.4-macos-arm64.tar.gz"
    sha256 "4dc93559d36b09f9c4918be020f53130113cd1620fc3fa7ebf326aea092753df"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.4/pdprobe-0.3.4-linux-x86_64.tar.gz"
    sha256 "d38964073eb9262413f85bfe1b7a6e46b778366abf67b0c35224c6c952028c52"
  end

  def install
    bin.install "pdprobe"
    bin.install_symlink "pdprobe" => "pdctl"
    lib.install "libpdprobe.a" if File.exist?("libpdprobe.a")
    include.install Dir["include/*.h"] if Dir.exist?("include")
    (pkgshare/"udev").install "99-pdprobe.rules" if File.exist?("99-pdprobe.rules")
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  def caveats
    <<~EOS
      Compare 3 A and 5 A cables offline without a meter or license key.
        pdprobe audit --charger AD652G --at-mv 20000 --json

      At 20 V, the Xiaomi AD652G allows up to 60 W or 65 W on USB-C alone.
      With USB-A in use, both cables top out at 45 W.
      https://www.raymonddeoliveira.com/software/pdprobe?src=homebrew
    EOS
  end

  test do
    assert_match "pdprobe 0.3.4", shell_output("#{bin}/pdprobe --version")
    assert_match "pdprobe 0.3.4", shell_output("#{bin}/pdctl --version")
    labels = shell_output("#{bin}/pdprobe audit --charger AD652G --at-mv 20000 --json")
    assert_match "\"ceiling_3a_mw\":60000", labels
    assert_match "\"ceiling_3a_mw\":45000", labels
    assert_match "\"ceiling_5a_mw\":65000", labels
    assert_match "\"ceiling_5a_mw\":45000", labels
    describe_json = shell_output("#{bin}/pdprobe --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "\"km003c\"", shell_output("#{bin}/pdprobe probe --sim --json")
    assert_match "\"dry_run\":true", shell_output("#{bin}/pdprobe trigger --sim --voltage-mv 9000 --dry-run --json")
  end
end
