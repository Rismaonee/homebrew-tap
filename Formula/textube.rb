class Textube < Formula
  desc "TUI YouTube Music Player in the terminal"
  homepage "https://github.com/Rismaonee/textube"
  url "https://github.com/Rismaonee/textube/releases/download/v1.0.0/textube.tar.gz"
  sha256 "1c1dd2ce21a00e6388cf02fa07e3f63034ae5bd916c22c3cc515d42f2fe89b21"
  license "MIT"

  depends_on "python"
  depends_on "mpv"

  def install
    # Copy all files to libexec
    libexec.install "app.py", "playback.py", "requirements.txt"

    # Write wrapper launcher
    (bin/"textube").write <<~EOS
      #!/bin/bash
      export PATH="/opt/homebrew/bin:/usr/local/bin:\/Users/drx/.gemini/antigravity-cli/bin:/Users/drx/.antigravity-ide/antigravity-ide/bin:/Users/drx/.local/bin:/Users/drx/.antigravity/antigravity/bin:/Users/drx/.local/bin:/Users/drx/.swiftly/bin:/Library/Frameworks/Python.framework/Versions/3.13/bin:/Library/Frameworks/Python.framework/Versions/3.13/bin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/Library/Apple/usr/bin:/opt/homebrew/bin:/Users/drx/development/flutter/bin:/Users/drx/.spicetify:/Users/drx/.spicetify"
      cd "#{libexec}"
      if [ ! -d ".venv" ]; then
        python3 -m venv .venv >/dev/null
        .venv/bin/pip install -r requirements.txt >/dev/null
      fi
      exec .venv/bin/python3 app.py "\"
    EOS
  end

  test do
    assert_predicate bin/"textube", :exist?
  end
end
