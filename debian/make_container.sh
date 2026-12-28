#!/bin/bash -e
# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: Copyright © 2021 Erez Geva <ErezGeva2@gmail.com>
#
# @author Erez Geva <ErezGeva2@@gmail.com>
# @copyright © 2021 Erez Geva
#
# script to create container for building and create Debian packages
# https://www.debian.org/releases/
# Ver   Name        Release  EOL      Status
# 13    trixie      2025.08  2028.08  stable
# 14    forky                         testing
###############################################################################
set_dist_args()
{
  dpkgs="$dpkgs_all"
  local -n d=dpkgs_$1
  for m in $d; do
    if [[ $m =~ @$ ]]; then
      # Package per architecture
      p=${m%@}
      dpkgs+=" $p:$arch"
      for a in $archs; do
        dpkgs+=" $p:$a"
      done
    else
      dpkgs+=" $m"
    fi
  done
}
main()
{
  local -r base_dir="$(dirname "$(realpath "$0")")"
  source "$base_dir/../tools/make_container.sh"
  local a n m p dist ename
  local -r repo=http://ftp.de.debian.org/debian
  local -r names='trixie forky'
  local -r arch=$(dpkg --print-architecture) # amd64
  local -r archs='arm64'
  local -r dpkgs_trixie='libcriterion-dev phpunit'
  local dpkgs_forky='liblua5.5-dev@ lua5.5'
  local dpkgs_arch='libstdc++6 pkgconf librtpi-dev libgcrypt20-dev
    libpython3-all-dev tcl-dev libpython3-dev libperl-dev
    libgtest-dev libgmock-dev lua-posix
    libssl-dev libgnutls28-dev nettle-dev libsystemd-dev'
  # TODO: installing from local folder
  # - We need to install 'ruby-dev' at the end of the container build,
  #   as we use a manualy fix 'ruby2-keywords'.
  # - 'libchrony' is not in Debian repositories
  #   build using debian files in 'libchrony.txz'.
  # - forky miss the 'libcriterion-dev' package, use the trixie package.
  #   Add 'libcriterion-dev' dependencies.
  dpkgs_forky+=' libboxfort-dev libffi-dev libgit2-dev libnanomsg-dev'
  #############################################################################
  for n in 1-0 {2..4};do dpkgs_arch+=" liblua5.$n-dev";done
  #############################################################################
  local no_cache use_srv srv_ns args dock_file use_b use_f container_tool
  local container_resources
  tool_container_get_opts "$@"
  [[ -z "$use_b" ]] || ename=".$use_b"
  if [[ -z "$use_srv" ]]; then
    local -r bname=deb.
    for dist in $names; do clean_cont $bname$dist$ename; done
  else
    local -r bname=$srv_ns/deb.
    ename+=:latest
  fi
  # Packages per architecture
  for n in $dpkgs_arch; do
    # Main architecture
    dpkgs_all+=" $n:$arch"
    for a in $archs; do
      dpkgs_all+=" $n:$a"
    done
  done
  for a in $archs; do
    n="$(dpkg-architecture -a$a -qDEB_TARGET_GNU_TYPE 2> /dev/null)"
    dpkgs_all+=" g++-$n"
  done
  local dpkgs all_args="$args"
  make_args repo arch
  all_args+="$args"
  if [[ -n "$use_f" ]] && grep -q '^FROM[^/]*$' "$dock_file" ; then
    sed -i "s%^FROM %FROM $use_f%" "$dock_file"
    local -r did_use_f=1
  fi
  for dist in $names; do
    make_args dist
    set_dist_args $dist
    cmd $container_tool build $container_resources $no_cache -f "$dock_file"\
        $all_args $args\
        --build-arg ARCHS="$archs"\
        --build-arg DPKGS="$dpkgs" -t $bname$dist$ename .
    if [[ -n "$use_srv" ]]; then
      cmd $container_tool push $bname$dist$ename
    fi
  done
  [[ -z "$did_use_f" ]] || sed -i "s%^FROM $use_f%FROM %" "$dock_file"
  clean_unused_images
}
main "$@"
ext()
{
docker run -it -w /home/builder/libptpmgmt -u builder\
  -v $(realpath .):/home/builder/debian deb.trixie
docker run -it -w /home/builder/libptpmgmt -u builder\
  -v $(realpath .):/home/builder/debian deb.forky

podman run -it -w /home/builder/libptpmgmt -u builder\
  -v $(realpath .):/home/builder/debian deb.trixie
podman run -it -w /home/builder/libptpmgmt -u builder\
  -v $(realpath .):/home/builder/debian deb.forky
}
