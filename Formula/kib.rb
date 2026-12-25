class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.69/kib-0.5.69-darwin-amd64.tar.gz"
      sha256 "afd880fc8c02d5308e37ad14cc64787a1080babd9365bf49e2c814d87a3d8534"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.69/kib-0.5.69-darwin-arm64.tar.gz"
      sha256 "5107d09605a155f1cf2c35095fff79503dfc27cddb3e02374e49113b2e4497cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.69/kib-0.5.69-linux-amd64.tar.gz"
      sha256 "bff78b4735b890a366ec87ef8b8c5a9e06540d4611782c88301224aab8077f86"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.69/kib-0.5.69-linux-arm64.tar.gz"
      sha256 "fe99260efbc9e25d4a412ce371c44a259beb0fb58b808e18b04c0422d3b41a70"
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
