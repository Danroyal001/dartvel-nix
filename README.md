# dartvel-nix

Nix flake for the [Dartvel](https://dartvel.dev) command line. Written by
`dartvel build linux --format nix` at every release; the binary is downloaded from
https://dl.dartvel.dev and checked against the hash in `sources.json`.

    nix run github:Danroyal001/dartvel-nix -- --version
    nix profile install github:Danroyal001/dartvel-nix

Dartvel's licence (FSL-1.1-MIT) is unfree to Nix; the flake allows exactly this one
package, so no global `allowUnfree` is needed. Linux x86_64 only for now.
