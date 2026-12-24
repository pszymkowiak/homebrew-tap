class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.68/kib-0.5.68-darwin-amd64.tar.gz"
      sha256 "4e986109c3291928935e130baa217d574aaa91e0231d7a92822f0dbfa48d3af0"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.68/kib-0.5.68-darwin-arm64.tar.gz"
      sha256 "54440c28d87d04a4d7ee9b6b57311ff350ba506265c97259fd894601265f9d2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.68/kib-0.5.68-linux-amd64.tar.gz"
      sha256 "c19dc52b1d92ac4c21753385988555d03def4e0c0058aee5e84673229752b181"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.68/kib-0.5.68-linux-arm64.tar.gz"
      sha256 "6d464a017ae8754fd5062b8cdd854780645091a5b8392e6237ad3e321d4de9d0"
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
