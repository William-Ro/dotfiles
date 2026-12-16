_: {
  programs = {
    umbriel.enable = true;
    noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  services.displayManager.noctalia-greeter.enable = true;
}
