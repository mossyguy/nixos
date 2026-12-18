{
  darwin,
  lib,
  stdenv,
  fetchurl,
  fixDarwinDylibNames,
  autoPatchelfHook,
  unar,
  zlib,
}:

stdenv.mkDerivation (fattrs: {
  pname = "kotlin-lsp";
  version = "271.3588.0";
  
  src = fetchurl {
    url = {
      "x86_64-linux" = "https://download.jetbrains.com/language-server/kotlin-server/${fattrs.version}/kotlin-server-${fattrs.version}.tar.gz";
      "aarch64-linux" = "https://download.jetbrains.com/language-server/kotlin-server/${fattrs.version}/kotlin-server-${fattrs.version}-aarch64.tar.gz";
      "aarch64-darwin" = "https://download.jetbrains.com/language-server/kotlin-server/${fattrs.version}/kotlin-server-${fattrs.version}-aarch64.sit";
    }.${stdenv.system} or (throw "unsupported system");

    hash = {
      "x86_64-linux" = "sha256-AjLPlZ/1nhOMfOLoZlAYykYiytEIjWOqcn5bT2znNxc=";
      "aarch64-linux" = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
      "aarch64-darwin" = "sha256-23LwK0pwk2Ez1m/751QLvtHaN0CrSCLcZoTt0E5RspY=";
    }.${stdenv.system} or (throw "unsupported system");
  };

  dontConfigure = true;
  dontBuild = true;
  dontStrip = stdenv.isDarwin;

  autoPatchelfIgnoreMissingDeps = [
    "libX11.so.6"
    "libXext.so.6"
    "libXi.so.6"
    "libXrender.so.1"
    "libXtst.so.6"
    "libXrandr.so.2"
    "libasound.so.2"
    "libc.musl-x86_64.so.1"
    "libc.musl-aarch64.so.1"
    "libwayland-client.so.0"
    "libwayland-cursor.so.0"
    "libxkbcommon.so.0"
    "libfreetype.so.6"
  ];

  buildInputs = [ stdenv.cc.cc.lib zlib ];

  nativeBuildInputs = if stdenv.isDarwin
    then [ fixDarwinDylibNames darwin.autoSignDarwinBinariesHook ]
    else [ autoPatchelfHook ];

  unpackCmd = lib.optionalString stdenv.isDarwin "${lib.getExe unar} $curSrc";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/kotlin-lsp
    cp -r bin jbr lib modules plugins product-info.json build.txt $out/share/kotlin-lsp/

    mkdir -p $out/bin
    ln -s ../share/kotlin-lsp/bin/intellij-server $out/bin/kotlin-lsp

    runHook postInstall
  '';


  meta = {
    description = "Official Kotlin language server from JetBrains (LSP, based on IntelliJ IDEA)";
    homepage = "https://github.com/Kotlin/kotlin-lsp";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "kotlin-lsp";
  };
})
