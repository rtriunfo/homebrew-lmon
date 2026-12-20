class Lmon < Formula
  desc "Phone-friendly terminal system monitor for Linux"
  homepage "https://github.com/rtriunfo/lmon"
  url "https://github.com/rtriunfo/lmon/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "d4438a5a6876c42c7aa0200aca6d63cd66683bf5a692041fb727bec33b4c7fbd"
  license "MIT"

  bottle do
    root_url "https://github.com/rtriunfo/homebrew-lmon/releases/download/lmon-1.5.0"
    sha256 cellar: :any_skip_relocation, all: "5982964216d91f1ce3d3fe7d0992390097c0c78d054294771c30d497ccd66a98"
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
