class Lmon < Formula
  desc "Phone-friendly terminal system monitor for Linux"
  homepage "https://github.com/rtriunfo/lmon"
  url "https://github.com/rtriunfo/lmon/archive/refs/tags/v1.3.2.tar.gz"
  sha256 "3ca7af2d31f33ccd2517d5a854d5568ab7f61fbef410707cf0f23f81da540416"
  license "MIT"

  bottle do
    root_url "https://github.com/rtriunfo/homebrew-lmon/releases/download/lmon-1.3.2"
    sha256 cellar: :any_skip_relocation, all: "66693e06b5600a871d7151ffc3b930fa193686fef7e0fcfe469f05dbca249a03"
  end

  depends_on :linux
  depends_on "python@3.15"

  def install
    python3 = formula_opt_bin("python@3.15")/"python3.15"
    system python3, "build.py", "lmon", "brew"
    # lmon is a zipapp; keep it untouched and run it with brew's Python.
    libexec.install "lmon"
    (bin/"lmon").write <<~SH
      #!/bin/sh
      exec "#{python3}" "#{libexec}/lmon" "$@"
    SH
    chmod 0755, bin/"lmon"
  end

  test do
    assert_match "lmon #{version} (brew)", shell_output("#{bin}/lmon --version")
    assert_match "CPU", shell_output("#{bin}/lmon --dump 54x20")
  end
end
