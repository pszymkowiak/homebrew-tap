class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.71/kib-0.5.71-darwin-amd64.tar.gz"
      sha256 "9d12cdbfe2edcec838a636e760946457aed798fbc8ead3c598fc80a56ac9f5bb"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.71/kib-0.5.71-darwin-arm64.tar.gz"
      sha256 "38fe18a632c8ae6fe3fe2e114b83706767e08ce139d4be9f8c4f03ed0873b405"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.71/kib-0.5.71-linux-amd64.tar.gz"
      sha256 "68b883a84de4a22841e55c019b39e8fdd7817fa8c1451f0afa7107fc74678e68"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.71/kib-0.5.71-linux-arm64.tar.gz"
      sha256 "1170ba57383212d5a5718db93788e0fbae43e38646ee6087b446ea202388eda7"
    end
  end

  def install
    bin.install "kib"
  end

  def caveats
    on_macos do
      <<~EOS
        On macOS kib is the client (kib tui, kib apply, kib convert), local clusters in
        Docker or Podman (kib cluster) and the control plane (kib server). The node
        (kib node, kib serve, kib pull) needs Linux: run it on a Linux host or VM and
        point it at the server.
      EOS
    end
  end

  test do
    ENV["DO_NOT_TRACK"] = "1"
    assert_match "kib #{version}", shell_output("#{bin}/kib version")
  end
end
