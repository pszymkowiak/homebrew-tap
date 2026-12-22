class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.66/kib-0.5.66-darwin-amd64.tar.gz"
      sha256 "4bd452b011bbe41480bc00e948886d23cdd770bd1fae72358c519604290159d2"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.66/kib-0.5.66-darwin-arm64.tar.gz"
      sha256 "30c9019721ce86dbcedbf95bac2280d0b07bca60e647e9e8cfb90abc2ba527a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.66/kib-0.5.66-linux-amd64.tar.gz"
      sha256 "7ce40752c67d87241f13ef3ad60ca1e7ad940825bb98b0d0282e6a27013b7816"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.66/kib-0.5.66-linux-arm64.tar.gz"
      sha256 "37b3b1c7e22a93135cd948d4aa813d7c2a22525e725f5c221ae12801fced6e7d"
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
