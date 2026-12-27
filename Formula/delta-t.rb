class DeltaT < Formula
  include Language::Python::Virtualenv

  desc "Defender vs. Attacker Time Margin (Δt = τ_A − τ_D) vulnerability triage CLI"
  homepage "https://deltat.dev"
  url "https://github.com/ThatRetiredDude/delta-t/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "2123a3f9df91279506929f200e0a16c3ba4a056b27f80e2bb0e76c0b5ce2d9cb"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    output = shell_output("#{bin}/delta-t assess --repo #{prefix} --cwe CWE-89 --cvss 8.8 --offline --json")
    assert_match '"schema_version": "carver-v/1.0-draft"', output
  end
end
