{ config, ... }:
let
  inherit (config.palette) terminal;
in
{
  programs.starship = {
    enable = true;
    settings = {
      palette = config.palette.name;
      palettes.${config.palette.name} = {
        inherit (terminal.normal)
          black
          red
          green
          yellow
          blue
          cyan
          white
          ;
        purple = terminal.normal.magenta;
        bright-black = terminal.bright.black;
        bright-red = terminal.bright.red;
        bright-green = terminal.bright.green;
        bright-yellow = terminal.bright.yellow;
        bright-blue = terminal.bright.blue;
        bright-purple = terminal.bright.magenta;
        bright-cyan = terminal.bright.cyan;
        bright-white = terminal.bright.white;
      };
      line_break.disabled = true;
      aws.symbol = " ";
      buf.symbol = " ";
      bun.symbol = " ";
      c.symbol = " ";
      cpp.symbol = " ";
      cmake.symbol = " ";
      conda.symbol = " ";
      crystal.symbol = " ";
      dart.symbol = " ";
      deno.symbol = " ";
      directory.read_only = " 󰌾";
      docker_context.symbol = " ";
      elixir.symbol = " ";
      elm.symbol = " ";
      fennel.symbol = " ";
      fortran.symbol = " ";
      fossil_branch.symbol = " ";
      gcloud.symbol = " ";
      git_branch.symbol = " ";
      git_commit.tag_symbol = "  ";
      golang.symbol = " ";
      gradle.symbol = " ";
      guix_shell.symbol = " ";
      haskell.symbol = " ";
      haxe.symbol = " ";
      hg_branch.symbol = " ";
      hostname.ssh_symbol = " ";
      java.symbol = " ";
      julia.symbol = " ";
      kotlin.symbol = " ";
      lua.symbol = " ";
      memory_usage.symbol = "󰍛 ";
      meson.symbol = "󰔷 ";
      nim.symbol = "󰆥 ";
      nix_shell.symbol = " ";
      nodejs.symbol = " ";
      ocaml.symbol = " ";
      package.symbol = "󰏗 ";
      perl.symbol = " ";
      php.symbol = " ";
      pijul_channel.symbol = " ";
      pixi.symbol = "󰏗 ";
      python.symbol = " ";
      rlang.symbol = "󰟔 ";
      ruby.symbol = " ";
      rust.symbol = "󱘗 ";
      scala.symbol = " ";
      status.symbol = " ";
      swift.symbol = " ";
      xmake.symbol = " ";
      zig.symbol = " ";

    };
  };
}
