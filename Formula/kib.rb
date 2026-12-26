class Kib < Formula
  desc "Small, fast, Kubernetes-compatible control plane and node agent in one binary"
  homepage "https://github.com/pszymkowiak/kib"
  license "Apache-2.0"

  # kib.sh writes the versions and the checksums below.
  on_macos do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.72/kib-0.5.72-darwin-amd64.tar.gz"
      sha256 "ad8c5f2992405d22e807071ace742fe6b57a3d6ff4d7a702a03d90455149dcc4"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.72/kib-0.5.72-darwin-arm64.tar.gz"
      sha256 "8d86f947a592b56d036936294b501b822c0f765d24b20e896dfe1d77105d4566"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.72/kib-0.5.72-linux-amd64.tar.gz"
      sha256 "35ce30c863975b84a827c47cae90a39f2fb5b380824230a51221f842531ecb9d"
    end
    on_arm do
      url "https://github.com/pszymkowiak/kib/releases/download/v0.5.72/kib-0.5.72-linux-arm64.tar.gz"
      sha256 "14676a59af227af04e7683be91ac389289e0d216e0e1cd35d7401d37c6e540e8"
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
