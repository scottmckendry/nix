{
  utils,
  theme,
  inputs,
  ...
}:
{
  den.aspects.nvim.hjem =
    { host, pkgs, ... }:
    let
      mkSym = utils.mkSymlink host.repoRoot pkgs;
      nib = inputs.nib.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      packages = with pkgs; [
        bash-language-server
        copilot-language-server
        emmylua-ls
        gh-markdown-preview
        imagemagick
        neovim
        gcc
        gnumake
        nib
        nixfmt
        pi-coding-agent
        powershell-editor-services
        prettier
        shfmt
        stylua
        tailwindcss-language-server
        taplo
        tree-sitter
        vscode-langservers-extracted
        yaml-language-server
      ];

      files = {
        ".config/nvim".source = mkSym "nvim";
        ".config/pi".source = mkSym "dotfiles/pi";
        ".local/share/applications/nvim-xdg.desktop".source = ../dotfiles/applications/nvim-xdg.desktop;
        ".config/pi/themes/cyberdream.json".source = theme.pi;
      };
    };
}
