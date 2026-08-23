{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/21.05.tar.gz") { },
}:

pkgs.mkShell {
  name = "beignet-test-shell";

  buildInputs = [
    pkgs.intel-ocl
    pkgs.ocl-icd
    pkgs.beignet
    pkgs.clinfo
  ];

  shellHook = ''
    export OCL_ICD_VENDORS="${pkgs.beignet}/etc/OpenCL/vendors"
    export NIXPKGS_ALLOW_UNFREE=1
  '';
}
