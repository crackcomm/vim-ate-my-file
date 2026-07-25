{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  unzip,
}:
let
  version = "0.45.0";
  system = stdenv.hostPlatform.system;
  systemToBinary = {
    "x86_64-linux" = {
      name = "app-x86_64-unknown-linux-gnu.zip";
      sha256 = "78931ae35ebac33d9a72b3aecea3e3d62d6e5b0b718ac8bbedfbe69d68421e41";
    };
    "aarch64-linux" = {
      name = "app-aarch64-unknown-linux-gnu.zip";
      sha256 = "62b60892dafacfa76d6de87157659f880bbf85ff38bdab52db12f1f14ec60f94";
    };
  };
in
stdenv.mkDerivation rec {
  pname = "ast-grep";
  inherit version;
  src = fetchurl {
    url = "https://github.com/ast-grep/ast-grep/releases/download/${version}/${systemToBinary.${system}.name}";
    inherit (systemToBinary.${system}) sha256;
  };

  buildInputs = [ unzip ];
  nativeBuildInputs = [
    autoPatchelfHook
    stdenv.cc.cc.lib
  ];

  unpackPhase = ":"; # skip automatic unpacking

  installPhase = ''
    mkdir -p $out/bin
    unzip -d $out/bin $src
    chmod +x $out/bin/sg
  '';
}
