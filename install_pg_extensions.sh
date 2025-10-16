#!/usr/bin/env bash
set -euo pipefail

install_wal2json() {
  echo "[wal2json] Starting installation..."
  local tarball="wal2json-wal2json_2_6.tar.gz"
  local src_dir="wal2json-wal2json_2_6"

  if [[ ! -f "$tarball" ]]; then
    echo "[wal2json] Error: $tarball not found in $(pwd)" >&2
    exit 1
  fi

  tar -zxf "$tarball"

  if [[ ! -d "$src_dir" ]]; then
    echo "[wal2json] Error: source directory $src_dir not found after extraction" >&2
    exit 1
  fi

  (
    cd "$src_dir"
    make
    make install
  )
  echo "[wal2json] Installation finished."
}

install_age() {
  echo "[AGE] Starting installation..."
  local tarball="apache-age-1.5.0-src.tar.gz"

  if [[ ! -f "$tarball" ]]; then
    echo "[AGE] Error: $tarball not found in $(pwd)" >&2
    exit 1
  fi

  tar -zxf "$tarball"

  # The extracted directory can be either apache-age-1.5.0 or apache-age-1.5.0-src depending on packaging
  local src_dir=""
  if [[ -d "apache-age-1.5.0" ]]; then
    src_dir="apache-age-1.5.0"
  elif [[ -d "apache-age-1.5.0-src" ]]; then
    src_dir="apache-age-1.5.0-src"
  else
    echo "[AGE] Error: expected source directory not found after extraction" >&2
    exit 1
  fi

  (
    cd "$src_dir"
    make
    make install
  )
  echo "[AGE] Installation finished."
}

install_ip4r() {
  echo "[ip4r] Starting installation..."
  local tarball="ip4r-2.4.2.tar.gz"
  local src_dir="ip4r-2.4.2"

  if [[ ! -f "$tarball" ]]; then
    echo "[ip4r] Error: $tarball not found in $(pwd)" >&2
    exit 1
  fi

  tar -zxf "$tarball"

  if [[ ! -d "$src_dir" ]]; then
    echo "[ip4r] Error: source directory $src_dir not found after extraction" >&2
    exit 1
  fi

  (
    cd "$src_dir"
    make
    make install
  )
  echo "[ip4r] Installation finished."
}

install_wal2json
install_age
install_ip4r
