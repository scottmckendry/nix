# make the displaylink package buildable headlessly.
final: prev:
let
  src = (prev.displaylink.override { requireFile = args: args; }).src;

  zipUrl =
    let
      matches = builtins.match ".*(https://www\.synaptics\.com/sites/default/files/exe_files/[^ \n]+).*" src.message;
    in
    if matches == null then
      throw ''
        displaylink overlay: could not extract a Synaptics download URL from
        the upstream message. The nixpkgs displaylink message format may have
        changed. Message was:

        ${src.message}
      ''
    else
      builtins.head matches;
in
{
  # TODO: remove once nixpkgs ships evdi with the Linux 7.4 fixes
  linuxPackages_latest = prev.linuxPackages_latest.extend (
    _kfinal: kprev: {
      evdi = kprev.evdi.overrideAttrs (old: {
        version = "1.15.1-51748043";
        src = prev.fetchFromGitHub {
          owner = "DisplayLink";
          repo = "evdi";
          rev = "51748043f3f884a9eff38f11a7cf90daaa3de755";
          hash = "sha256-uey09DPu5AhwLbNTVP0APl07rXzqtbLbLllFFJ47H54=";
        };
        patches = [ ];
      });
    }
  );

  displaylink = prev.displaylink.overrideAttrs (old: {
    src = final.fetchurl {
      inherit (src) name hash;
      url = zipUrl;
    };
  });
}
