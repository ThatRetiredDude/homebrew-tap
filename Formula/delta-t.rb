class DeltaT < Formula
  include Language::Python::Virtualenv

  desc "Defender vs. Attacker Time Margin (Δt = τ_A − τ_D) vulnerability triage CLI"
  homepage "https://deltat.dev"
  url "https://github.com/ThatRetiredDude/delta-t/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "fd047dbe68376798b3592cafc55a618f2547657581c9511ed1df11f454969cc0"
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
