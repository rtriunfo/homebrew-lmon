class Lmon < Formula
  desc "Phone-friendly terminal system monitor for Linux"
  homepage "https://github.com/rtriunfo/lmon"
  url "https://github.com/rtriunfo/lmon/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "34bd881bf3ecc3ccb43567e38672ca6f096bcd9d0a2f91d5a549d248940e43c8"
  license "MIT"

  bottle do
    root_url "https://github.com/rtriunfo/homebrew-lmon/releases/download/lmon-1.7.0"
    sha256 cellar: :any_skip_relocation, all: "638df6fe86c87faeb5f2cebd2be94b25e891d5421ecd3f556da3a990208fa3f5"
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
