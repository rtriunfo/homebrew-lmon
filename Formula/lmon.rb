class Lmon < Formula
  desc "Phone-friendly terminal system monitor for Linux"
  homepage "https://github.com/rtriunfo/lmon"
  url "https://github.com/rtriunfo/lmon/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "fed04f932755255c9f09af5f8f9ae199e6b2784e687ed87dba20e415777c1a45"
  license "MIT"

  bottle do
    root_url "https://github.com/rtriunfo/homebrew-lmon/releases/download/lmon-1.6.0"
    sha256 cellar: :any_skip_relocation, all: "f7d4cf6f9225d987e2ea46d151390f4febcd8816bcf414c8d1810c1bee59e0a2"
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
