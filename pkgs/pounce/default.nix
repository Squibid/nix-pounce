# SPDX-FileCopyrightText: 2022 Ethel Morgan
#
# SPDX-License-Identifier: MIT

{ curl, fetchgit, lib, libressl, libxcrypt, pkg-config, sqlite, stdenv }:

stdenv.mkDerivation {
  pname = "pounce";
  version = "latest";

  src = fetchgit {
    url = "https://git.causal.agency/pounce";
    hash = "sha256-7FAB5kNOg465x8MFTyndJD4pqxJ6Wu3av+CbXGZuxWA=";
    rev = "60cbef45a90054c408a6ccaf043c31670fc37911";
  };

  buildInputs = [ curl.dev libressl libxcrypt sqlite ];

  configureFlags = [ "--enable-edit" "--enable-notify" "--enable-palaver" ];

  nativeBuildInputs = [ pkg-config ];

  buildFlags = [ "all" ];

  meta = with lib; {
    homepage = "https://git.causal.agency/pounce/about/";
    description = "IRC pouncer :3";
    license = licenses.gpl3;
  };
}
