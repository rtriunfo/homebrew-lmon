class Lmon < Formula
  desc "Phone-friendly terminal system monitor for Linux"
  homepage "https://github.com/rtriunfo/lmon"
  url "https://github.com/rtriunfo/lmon/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "0eb2ff28f1c7e03e69828c26ae07ed545077046f78677c548ca66c8e6236d454"
  license "MIT"

  depends_on :linux
  depends_on "python@3.15"

  def install
    python3 = formula_opt_bin("python@3.15")/"python3.15"
    system python3, "build.py", "lmon", "brew"
    # lmon is a zipapp: swap its "#!/usr/bin/env python3" line for brew's Python,
    # editing bytes because the rest of the file is a zip archive.
    data = File.binread("lmon")
    odie "lmon: unexpected shebang" unless data.start_with?("#!/usr/bin/env python3\n")
    File.binwrite("lmon", "#!#{python3}\n" + data.byteslice(23..))
    bin.install "lmon"
  end

  test do
    assert_match "lmon #{version} (brew)", shell_output("#{bin}/lmon --version")
    assert_match "CPU", shell_output("#{bin}/lmon --dump 54x20")
  end
end
