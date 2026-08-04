{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    (python314.withPackages (ps: [ ]))
    tokn
    gh
  ];
}
