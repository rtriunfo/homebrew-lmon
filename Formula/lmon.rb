class Lmon < Formula
  desc "Phone-friendly terminal system monitor for Linux"
  homepage "https://github.com/rtriunfo/lmon"
  url "https://github.com/rtriunfo/lmon/archive/refs/tags/v1.3.1.tar.gz"
  sha256 "4fef88a460f51d47b96ab28c0ce10ec19d79d7ac0ca237e470f774baf2fbdf54"
  license "MIT"

  bottle do
    root_url "https://github.com/rtriunfo/homebrew-lmon/releases/download/lmon-1.3.1"
    sha256 cellar: :any_skip_relocation, all: "0b26d35e0951f231dff46e20d3f9d16af0f837865f6a0ebbc1fd2e77edc8b4d5"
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
