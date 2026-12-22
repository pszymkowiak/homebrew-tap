class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.67/kib-0.5.67-darwin-amd64.tar.gz"
      sha256 "ae53328c1e8822c9318d3f70931b6b0bebf2531403ae06205c254a5d372c6fdb"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.67/kib-0.5.67-darwin-arm64.tar.gz"
      sha256 "601e749bc718db92bb366f8cf06a3999d28b68318401f79bcb0a7b9eb90cf7e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.67/kib-0.5.67-linux-amd64.tar.gz"
      sha256 "07cf96da80a5edb728d340c20c87100f9cf0a56e0dfbbe07b99f0b0845044bce"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.67/kib-0.5.67-linux-arm64.tar.gz"
      sha256 "5d5acbe77280bced032ec67f6acb4711523978de7c8941c26a43d9b61d6b940c"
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
