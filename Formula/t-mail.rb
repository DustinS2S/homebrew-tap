class TMail < Formula
  desc "Lightweight, zero-dependency CLI email client for terminal and Termux"
  homepage "https://github.com/DustinS2S/t-mail"
  url "https://github.com/DustinS2S/t-mail/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "53ae79d592f6aec8f5272b3f83e03a5220f98ada3fb260b8cc1ab85e6e5bc917"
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
