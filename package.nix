# inspired by nix's openjk/package.nix
# https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/op/openjk/package.nix#L158

# TODO add .desktop file

{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  libjpeg,
  libpng,
  libx11,
  zlib,
  minizip,
  openal-soft,
  git,
  libGL,
  SDL2,
  libglvnd,
  pkg-config,
  unstableGitUpdater,
}:

stdenv.mkDerivation {
  pname = "jk2mv";
  version = "unstable-2026-08-29";

  src = fetchFromGitHub {
    owner = "mvdevs";
    repo = "jk2mv";
    rev = "7d601454c3db68492289d4d4e3dc30bff39e4246";
    hash = "sha256-tg9/WAjJxpn3OyfMr+n22G46hAjb4Due8/T2ENXiZb0=";
    
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    git
  ];

  buildInputs = [
    libjpeg
    libpng
    zlib
    minizip
    openal-soft
    git
    SDL2
    libx11
    libglvnd
  ];

  cmakeFlags = [
    "-DBuildPortableVersion=OFF"
    "-DBuildMVMP=ON"
    "-DBuildMVDED=ON"
    "-DBuildMVSDK=ON"
    "-DCMAKE_BUILD_TYPE=Release"
  ];

  passthru.updateScript = unstableGitUpdater { };

  meta = {
    description = "JK2MV - improved, modernized JK2 client and server";
    homepage = "https://jk2mv.org";
    license = lib.licenses.gpl2Only;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ finem4n ];
  };
}
