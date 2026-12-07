class Ccblocks < Formula
  desc "Time-shift Claude sessions to match your working hours"
  homepage "https://github.com/designorant/ccblocks"
  url "https://github.com/designorant/ccblocks/archive/refs/tags/v1.1.6.tar.gz"
  sha256 "121b312ee09e1daafb1f8cc491aa816219b78ec4e9426f0e34f8a7efbf9aa834"
  license "MIT"

  depends_on "bash"

  def install
    # Stage runtime payload in libexec (matches repository layout)
    libexec.install Dir["libexec/*"]
    libexec.install "VERSION"

    # Install documentation at prefix (mirrors GitHub repo layout)
    prefix.install "LICENSE", "README.md", "CONTRIBUTING.md"

    # Create exec wrapper in bin (Homebrew best practice)
    bin.write_exec_script libexec/"ccblocks"
  end

  def caveats
    <<~EOS
      To get started:
        ccblocks setup

      Homebrew does not remove the scheduled jobs. Before `brew uninstall ccblocks`, run:
        ccblocks uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccblocks --version")
  end
end
