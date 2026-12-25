class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.70/kib-0.5.70-darwin-amd64.tar.gz"
      sha256 "526ff90eb4d317f227eea917ead70f63c9865f5c91ffb8949adc4c086388432e"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.70/kib-0.5.70-darwin-arm64.tar.gz"
      sha256 "e1a18d4fcb87ca27be7a81d7e91c7491c0fde501486107c532a68e3afbe77a97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.70/kib-0.5.70-linux-amd64.tar.gz"
      sha256 "f15bbb13e3313e1b655a2877b459e67bdd8bd84bb2f76db8c48f1f52388241ac"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.70/kib-0.5.70-linux-arm64.tar.gz"
      sha256 "8207b5e0abbd17790720e828c804654b9312da2ad30bf7cded0d63c80e5216a3"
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
