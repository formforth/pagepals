{
  description = "PagePals Skill validation";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    waza-overlay = {
      url = "github:i9wa4/waza-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, waza-overlay, ... }:
    let
      eachSystem = nixpkgs.lib.genAttrs [
        "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux"
      ];
    in {
      apps = eachSystem (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          waza = waza-overlay.packages.${system}.waza;
          check = pkgs.writeShellApplication {
            name = "skill-check";
            runtimeInputs = [ waza pkgs.jq ];
            text = ''
              waza --no-update-check check skills/pagepals --format json |
                jq -e '.skills[], ((.skills | length) == 1 and .skills[0].ready == true)'
            '';
          };
        in {
          skill-check = {
            type = "app";
            program = "${check}/bin/skill-check";
          };
        });
    };
}
