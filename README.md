# pszymkowiak/tap

Homebrew formulas, for macOS and Linux.

```sh
brew install pszymkowiak/tap/kib
brew upgrade kib
```

[kib](https://github.com/pszymkowiak/kib): Kubernetes for your homelab and small clusters, in one static binary.
On macOS it is the client, local clusters in Docker or Podman, and the control plane; the node needs Linux.

Every hour, [a workflow](.github/workflows/kib.yml) brings the formula to kib's latest release. It verifies
the release's signature and installs it before publishing it. `./kib.sh` does the same by hand, and
`./kib.sh 0.5.66` goes to a given version.
