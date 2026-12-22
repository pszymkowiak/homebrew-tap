class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.65/kib-0.5.65-darwin-amd64.tar.gz"
      sha256 "2476ddc68a01d1a45299e0a1d9353b0e3b9ceb589a60a3c1c2052dfa2ece862a"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.65/kib-0.5.65-darwin-arm64.tar.gz"
      sha256 "ce57e9d06f7c838b87a79cc22e19afe49c3ef2ba432fa44d2cd2414e2b2cecc8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.65/kib-0.5.65-linux-amd64.tar.gz"
      sha256 "f8522ab4c9557e3c98e51a2c1a8c6cfb21a1b1df6f6d91514de116e54fd6a3d5"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.65/kib-0.5.65-linux-arm64.tar.gz"
      sha256 "006696d8b6ab4fbdd8b38aa7af4982ff6fc025c2678266f752c0bcae3c464172"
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
