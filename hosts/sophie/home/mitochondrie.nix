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
    stateVersion = "26.11";

    packages = [
      inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
    ];
  };

  modules.shell.enable = true;
}
