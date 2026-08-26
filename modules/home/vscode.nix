{ pkgs, pkgs-unstable, ... }:
let
  fontSize = 14;
  tabSize = 4;
  rule = 150;
in
{
  programs.vscode = {
    enable = true;
    extensions = [
      pkgs.vscode-extensions.ms-dotnettools.csharp
      pkgs.vscode-extensions.ms-dotnettools.csdevkit
      pkgs.vscode-extensions.ms-dotnettools.vscode-dotnet-runtime
      pkgs.vscode-extensions.golang.go
      pkgs.vscode-extensions.vue.volar
      pkgs.vscode-extensions.vscode-icons-team.vscode-icons
      pkgs-unstable.vscode-extensions.angular.ng-template
      (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
        mktplcRef = {
          name = "vscode-emacs-friendly";
          publisher = "lfs";
          version = "0.9.0";
          sha256 = "sha256-YWu2a5hz0qGZvgR95DbzUw6PUvz17i1o4+eAUM/xjMg=";
        };
      })
      (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
        mktplcRef = {
          name = "one-dark-darkened";
          publisher = "craft-labs";
          version = "0.1.3";
          sha256 = "sha256-YSyHp7ViKSp5x0kA3jOaSB7Abt/92PvCcmsuOh+FCWw=";
        };
      })
    ];

    userSettings = {
      workbench = {
        colorTheme = "One Dark Darkened";
        iconTheme = "vscode-icons";
        sideBar.location = "right";
        tree.indent = 20;
      };
      editor = {
        cursorStyle = "block";
        tabSize = tabSize;
        wordWrap = "wordWrapColumn";
        wordWrapColumn = rule;
        wrappingIndent = "indent";
        fontSize = fontSize;
        rulers = [ rule ];
        fontFamily = [
          "Jebrains Mono"
          "Google Sans Code"
          "Cascadia Code"
          "Fira Code"
        ];
        minimap.enabled = false;
        formatOnSave = true;
        formatOnPaste = true;
        formatOnType = true;
        "files.exclude" = {
          "**/obj" = true;
          "**/bin" = true;
        };
      };
    };
  };
}
