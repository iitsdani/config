{ config, lib, pkgs, ... }:

{
  # NOTE: access tokens for models should be managed manually
  # with the machine that is using it.

  programs.opencode = {
    enable = true;
    package = pkgs.llm-agents.opencode;
    settings = lib.mkMerge [
      (builtins.fromJSON (builtins.readFile ./opencode.json))
      { mcp.github.headers.Authorization = "Bearer {file:${config.sops.secrets.github-token.path}}"; }
    ];
    context = ./AGENTS.md;
  };

  sops.secrets.github-token = { };
}
