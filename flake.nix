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
          python = pkgs.python3.withPackages (ps: [ ps.pyyaml ]);
          waza = waza-overlay.packages.${system}.waza;
          check = pkgs.writeShellApplication {
            name = "skill-check";
            runtimeInputs = [ python waza pkgs.jq pkgs.gh ];
            text = ''
              python3 scripts/check-skill.py
              waza --no-update-check check skills/pagepals --format json |
                jq -e '
                  .skills as $skills |
                  ($skills[] | {name, ready, compliance, links, tokenBudget,
                    failures: [.specCompliance[]? | select(.passed != true)]}),
                  (($skills | length) == 1 and all($skills[];
                    ((.compliance.issues // []) | length) == 0 and
                    all(.specCompliance[]?; .passed == true) and
                    (.links.passed == true or (.links.valid // -1) == (.links.total // -2)) and
                    .tokenBudget.exceeded == false))
                '
              gh skill publish skills --dry-run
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
