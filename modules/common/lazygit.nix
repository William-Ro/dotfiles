{ config, ... }:
let
  inherit (config) palette;
in
{
  programs.lazygit = {
    enable = true;

    settings = {
      gui.theme = {
        activeBorderColor = [
          palette.primary
          "bold"
        ];
        inactiveBorderColor = [ palette.terminal.bright.black ];
        searchingActiveBorderColor = [
          palette.secondary
          "bold"
        ];
        optionsTextColor = [ palette.secondary ];
        selectedLineBgColor = [ palette.surface_container ];
        inactiveViewSelectedLineBgColor = [ palette.surface_container ];
        cherryPickedCommitFgColor = [ palette.secondary ];
        cherryPickedCommitBgColor = [ palette.surface_container ];
        unstagedChangesColor = [ palette.error ];
        defaultFgColor = [ palette.on_surface ];
      };

      git = {
        diffRenderers = [
          {
            colorArg = "always";
            command = "delta --color-only --dark --paging=never";
          }
        ];
      };
    };
  };
}
