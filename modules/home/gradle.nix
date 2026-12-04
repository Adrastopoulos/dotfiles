{
  programs.gradle = {
    enable = true;
    package = null;
    settings = {
      "org.gradle.daemon" = true;
      "org.gradle.daemon.idletimeout" = 900000;
      "org.gradle.parallel" = true;
    };
  };
}
