{ config, pkgs, ... }:
{
  imports =
    [ ## Includes :
      ../../configuration.nix
      ./Beaufort-hardware-configuration.nix
      ../../roles/dev.nix
      ../../modules/battery-management.nix
    ];

  boot = {
        loader = {
            systemd-boot.enable = false;
            grub = {
              enable = true;
              device = "nodev";
              efiSupport = true;
              useOSProber = true;
            };
            efi.canTouchEfiVariables = true;
        };
        initrd.kernelModules = [ "i8042" "atkbd" "hid_generic" "usbhid" ];
      };

  hardware = {
    enableAllFirmware = true;
    firmware = [ pkgs.sof-firmware ];
  };

  networking = {
    hostName = "Beaufort";
    networkmanager.enable = true;
  };

  services = {
    displayManager.gdm.enable = true;
    xserver = {
      enable = true;
      xkb = {
        layout = "fr";
        variant = "azerty";
        };
    };
  };
}
