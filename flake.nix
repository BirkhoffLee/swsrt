{
  description = "An utility to convert Superwhisper transcription result JSON into .SRT subtitles.
";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, rust-overlay, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        overlays = [ (import rust-overlay) ];
        pkgs = import nixpkgs {
          inherit system overlays;
        };
        rustVersion = pkgs.rust-bin.stable.latest.default;
      in
      {
        packages.default = pkgs.stdenv.mkDerivation {
          name = "swsrt";
          src = ./.;
          buildInputs = [ pkgs.cargo pkgs.rustc pkgs.git pkgs.cacert ];
          buildPhase = ''
            export SSL_CERT_FILE="${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
            export CARGO_HOME=$(mktemp -d)
            export CARGO_NET_GIT_FETCH_WITH_CLI=true
            export CARGO_REGISTRIES_CRATES_IO_PROTOCOL=git
            cargo build --release
          '';
          installPhase = "mkdir -p $out/bin && cp target/release/swsrt $out/bin";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [
            (rustVersion.override {
              extensions = [ "rust-src" ];
            })
            pkgs.cargo
            pkgs.rust-analyzer
            pkgs.gemini-cli
          ];
        };
      });
}
