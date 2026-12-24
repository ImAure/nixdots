{ configRoot, ... }:
{
  hjem.users.imaure.impors = map (file: configRoot + "/hjem/$(file)" + ".nix") [
    "hypr"
    "gtk"
    "qt"
  ];
}
