{
  description = "xenondevs renovate";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        inherit (pkgs) nushell;
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.nushell ];
      };
    };
}
