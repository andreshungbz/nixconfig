{
  den.aspects.kangaroo-computer = {
    nixos =
      { pkgs, ... }:
      {
        imports = [ ./_hardware.nix ];

        boot.initrd.kernelModules = [ "amdgpu" ];
        boot.kernelPackages = pkgs.linuxPackages_latest;

        boot.loader = {
          efi.canTouchEfiVariables = true;
          timeout = 5;

          systemd-boot = {
            enable = true;
            editor = false;
            consoleMode = "max";
            configurationLimit = 5;
            edk2-uefi-shell.enable = true;
            memtest86.enable = true;
            netbootxyz.enable = true;

            windows = {
              "windows" = {
                title = "Windows 11";
                efiDeviceHandle = "FS1";
              };
            };
          };
        };

        hardware = {
          amdgpu.opencl.enable = true;

          graphics = {
            enable = true;
            enable32Bit = true;
          };
        };

        zramSwap.enable = true;
      };
  };
}
