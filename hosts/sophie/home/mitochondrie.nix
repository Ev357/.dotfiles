{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ../../../modules
  ];

  home = {
    username = "mitochondrie";
    homeDirectory = "/home/mitochondrie";
    stateVersion = "27.05";

    packages = [
      inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
    ];
  };

  modules.shell.enable = true;
}
