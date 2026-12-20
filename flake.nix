{
  description = "Development environment for server-users";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
        "aarch64-linux"
      ];
      forEachSystem = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      # The Rust toolchain, plus OpenSSL and pkg-config, which the ssh2 crate
      # needs to build libssh2.
      devShells = forEachSystem (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            git
            cargo
            rustc
            rustfmt
            clippy
            pkg-config
            openssl
          ];
        };
      });
    };
}
