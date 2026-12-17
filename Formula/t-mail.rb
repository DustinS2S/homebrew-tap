class TMail < Formula
  desc "Lightweight, zero-dependency CLI email client for terminal and Termux"
  homepage "https://github.com/DustinS2S/t-mail"
  url "https://github.com/DustinS2S/t-mail/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "cd4110ea8bd94639a903819f17a705c6feaa64fff4f7ccbd31c4b400d1f7fd00"
  license "MIT"
  head "https://github.com/DustinS2S/t-mail.git", branch: "main"

  depends_on "python@3.13"

  def install
    libexec.install "src/tmail"
    python3 = Formula["python@3.13"].opt_bin/"python3.13"

    (bin/"tmail").write <<~EOS
      #!/bin/sh
      PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}" exec "#{python3}" -m tmail "$@"
    EOS
    chmod 0755, bin/"tmail"
    bin.install_symlink "tmail" => "t-mail"
  end

  test do
    assert_match "t-mail", shell_output("#{bin}/tmail --version")
    assert_match "t-mail", shell_output("#{bin}/t-mail --version")
    output = shell_output("TMAIL_CONFIG_DIR=#{testpath} #{bin}/tmail doctor")
    assert_match "diagnostics", output
  end
end
