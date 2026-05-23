class Zentyping < Formula
  desc "Satisfying keyboard piano for macOS"
  homepage "https://github.com/Rismaonee/zentyping"
  url "https://github.com/Rismaonee/zentyping/releases/download/v1.0.0/zentyping-mac.tar.gz"
  sha256 "98ba960af7f5ac992dad9557f0fe2af34b1a9f38c61c96a5eb2fc74aad3975fc"
  license "MIT"

  def install
    bin.install "zentyping"
  end

  test do
    system "#{bin}/zentyping", "--help"
  end
end
