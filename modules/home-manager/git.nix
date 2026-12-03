{
  flake.modules.homeManager.git = { pkgs, ... }: {
    # basic configuration of git, please change to your own
    programs.git = {
      enable = true;
      settings = {
        user.name = "Mazin Alhaddad";
        user.email = "mazin@getstate.dev";
      };
    };

    home.packages = [ pkgs.github-cli ];

  };
}
