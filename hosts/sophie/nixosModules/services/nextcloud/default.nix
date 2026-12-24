{pkgs, ...}: {
  services = {
    nextcloud = {
      package = pkgs.nextcloud35;
      hostName = "nextcloud";
      config.dbtype = "sqlite";
      settings = {
        trusted_domains = [
          "nextcloud.sophie-local.evest.dev"
          "nextcloud.sophie-ts.evest.dev"
          "sophie"
        ];
        overwriteprotocol = "https";
      };
    };
  };
}
