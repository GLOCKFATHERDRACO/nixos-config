{
  lib,
  osConfig,
  ...
}: let
  git = osConfig.git;
in {
  programs.git = {
    enable = true;

    # -- signing is optional: an empty key disables it instead of failing
    signing =
      {
        format = "ssh";
        signByDefault = git.key != "";
      }
      // lib.optionalAttrs (git.key != "") {
        key = git.key;
      };

    settings = {
      user.name = git.username;
      user.email = git.email;

      init.defaultBranch = git.branch;

      # -- every known host is cloned over ssh, never https
      url =
        lib.genAttrs
        (map (host: "ssh://git@${host}") git.hosts)
        (name: {
          insteadOf = "https://${lib.removePrefix "ssh://git@" name}";
        });
    };
  };
}
