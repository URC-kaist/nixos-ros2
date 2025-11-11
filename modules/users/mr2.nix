{ ... }:

{
  # User WITHOUT packages (Home Manager owns the user environment).
  users.users.mr2 = {
    isNormalUser = true;
    description = "mr2";
    extraGroups = [ "networkmanager" "wheel" ];
  };
}
