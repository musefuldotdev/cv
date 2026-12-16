{
  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs =
    inputs:
    let
      system = "x86_64-linux";
      pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        name = "cv";
        env.FONTCONFIG_FILE = pkgs.makeFontsConf {
          fontDirectories = [ pkgs.corefonts ];
          includes = [ ]; # Ignore system fonts.
        };
        packages = with pkgs; [
          nixd
          nixfmt
          typst
        ];
      };
    };
}
