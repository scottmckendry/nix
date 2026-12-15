{ inputs }:
[
  (import ./channels.nix { inherit inputs; })
  (import ./displaylink.nix)
]
