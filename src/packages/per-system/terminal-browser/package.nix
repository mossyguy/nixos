{
  lib,
  stdenv,
  fetchurl,
  makeWrapper,
  autoPatchelfHook,
  nss,
  gtk3,
  alsa-lib,
  mesa
}:

stdenv.mkDerivation rec {
  pname = "terminal-browser";
  version = "0.11.1";

  src = fetchurl {
    url = {
      "x86_64-linux" = "https://terminal-browser.sh/install/dl/stable/v${version}/terminal-browser-linux-x64.tar.gz";
      "aarch64-linux" = "https://terminal-browser.sh/install/dl/stable/v${version}/terminal-browser-linux-arm64.tar.gz";
      "aarch64-darwin" = "https://terminal-browser.sh/install/dl/stable/v${version}/terminal-browser-darwin-arm64.tar.gz";
    }.${stdenv.system} or (throw "unsupported system");

    hash = {
      "x86_64-linux" = "sha256-sIMnZVqjGQJgzzSAcpS+fHxmhaomOaOTBVt8ZJ7rOko=";
      "aarch64-linux" = "sha256-7zRDg16XUg5RDL29xF33/oQKCVqUipcAIn/GXPyGOHw=";      
      "aarch64-darwin" = "sha256-myF2nnS8B343mRFiN1XO2uS8rgSQkWbMl31M3KgxHG0=";
    }.${stdenv.system} or (throw "unsupported system");
  };

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isElf [
    autoPatchelfHook
  ] ++ [ makeWrapper ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    nss
    gtk3
    alsa-lib
    mesa
  ];  

  installPhase = ''
    mkdir -p $out/libexec/terminal-browser $out/bin
    cp -r * $out/libexec/terminal-browser/
    
    makeWrapper $out/libexec/terminal-browser/bin/terminal-browser $out/bin/terminal-browser
  '';

  meta = with lib; {
    description = "Terminal Browser";
    homepage = "https://terminal-browser.com";
    license = licenses.mit;
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
  };
}
