{ config, ... }:
{
  services.colima = {
    enable = true;
    colimaHomeDir = "${config.xdg.configHome}/colima";
    profiles.default.settings = {
      cpu = 10;
      disk = 256;
      memory = 16;
      arch = "aarch64";
      runtime = "docker";
      modelRunner = "docker";
      hostname = "colima";
      kubernetes = {
        enabled = false;
        version = "v1.35.0+k3s1";
        k3sArgs = [ "--disable=traefik" ];
        port = 0;
      };
      autoActivate = true;
      network = {
        address = false;
        mode = "shared";
        interface = "en0";
        preferredRoute = false;
        dns = null;
        dnsHosts = { };
        hostAddresses = false;
        gatewayAddress = "192.168.5.2";
      };
      forwardAgent = false;
      docker = { };
      vmType = "vz";
      portForwarder = "ssh";
      rosetta = true;
      binfmt = true;
      nestedVirtualization = false;
      mountType = "virtiofs";
      mountInotify = false;
      cpuType = "";
      provision = [
        {
          mode = "system";
          script = ''sysctl -w net.ipv4.ip_local_port_range="33000 34999"'';
        }
      ];
      sshConfig = true;
      sshPort = 0;
      mounts = [ ];
      diskImage = "";
      forceDiskImage = false;
      rootDisk = 20;
      env = { };
    };
  };

  home.sessionVariables.COLIMA_SAVE_CONFIG = "false";
}
