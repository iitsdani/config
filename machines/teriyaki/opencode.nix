{
  programs.opencode.settings.mcp.onshape = {
    type = "local";
    command = [ "npx" "-y" "@gpambrozio/onshape-mcp" ];
    timeout = 30000;
  };
}
