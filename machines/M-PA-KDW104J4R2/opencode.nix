{ config, lib, ... }:

{
  programs.opencode.settings.mcp = {
    databricks-italy = {
      type = "remote";
      url = "https://prima-databricks-italy.cloud.databricks.com/api/2.0/mcp/sql";
      oauth = false;
      headers.Authorization = "Bearer {file:${config.sops.secrets.databricks-it.path}}";
    };
    databricks-uk = {
      type = "remote";
      url = "https://prima-databricks-uk.cloud.databricks.com/api/2.0/mcp/sql";
      oauth = false;
      headers.Authorization = "Bearer {file:${config.sops.secrets.databricks-uk.path}}";
    };
    youtrack = {
      type = "remote";
      url = "https://prima-assicurazioni-spa.myjetbrains.com/mcp";
      oauth = false;
      headers.Authorization = "Bearer {file:${config.sops.secrets.youtrack.path}}";
      enabled = true;
    };
    datadog = {
      type = "remote";
      url = "https://mcp.datadoghq.eu/v1/mcp?toolsets=core,alerting";
    };
  };

  sops.secrets = lib.genAttrs [ "databricks-it" "databricks-uk" "youtrack" ] (_: { });
}
