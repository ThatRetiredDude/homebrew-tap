class SafariPilot < Formula
  desc "Live macOS Safari control for Google Antigravity and MCP agents"
  homepage "https://github.com/ThatRetiredDude/safari-pilot"
  url "https://github.com/ThatRetiredDude/safari-pilot/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "421bfb5aaab06ee00e0a8946844145eb2f8f7b561ae6e42b231208a1dc3a8577"
  license "Apache-2.0"

  depends_on :macos
  depends_on "node"

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"scripts/safari-pilot-mcp.mjs"
    (bin/"safari-pilot").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/scripts/safari-pilot-mcp.mjs" "$@"
    EOS
  end

  def caveats
    <<~EOS
      To enable Safari JavaScript automation:
        1. Open Safari → Settings → Advanced → "Show features for web developers"
        2. Open Safari → Settings → Developer → "Allow JavaScript from Apple Events"

      To install the full Google Antigravity plugin bundle (skills, rules, MCP config):
        cp -R "#{libexec}" ~/.gemini/config/plugins/safari-pilot
    EOS
  end

  test do
    output = pipe_output("#{bin}/safari-pilot", "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"ping\"}\n")
    assert_match '"id":1', output
  end
end
