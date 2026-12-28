# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: Copyright © 2021 Erez Geva <ErezGeva2@gmail.com>
#
# @author Erez Geva <ErezGeva2@@gmail.com>
# @copyright © 2021 Erez Geva
#
# Docker file for Fedora container for building and create rpm packages
# Search packages at: https://packages.fedoraproject.org/
###############################################################################
FROM docker.io/library/fedora
LABEL org.opencontainers.image.authors="Erez Geva <ErezGeva2@gmail.com>"\
      org.opencontainers.image.description="RPM build for libptpmgmt"
ARG UID USER
COPY rpm/pkgs /tmp
RUN --mount=type=cache,id=fedora-dnf,target=/var/cache/libdnf5,sharing=locked \
    dnf install -y --setopt=keepcache=1 gcc gcc-c++ libtool libtool-ltdl make\
    sudo automake autoconf yum-utils rpm-build dnf-utils fedora-packager\
    rpmdevtools doxygen graphviz perl php-devel ruby ruby-devel swig astyle\
    lua lua-devel python3-devel php python3 which gtest-devel gtest golang\
    perl-devel perl-ExtUtils-Embed lua-posix tcl tcl-devel clang openssl-libs\
    openssl-devel libgcrypt-devel gnutls-devel nettle-devel perl-Test-Class\
    cmake git pkgconfig m4 rubygem-test-unit gdb tclx\
    texlive-epstopdf ghostscript phpunit13 perl-File-Touch pandoc jq\
    chrpath patchelf discount gmock-devel cppcheck chrony quilt cmark tcllib\
    systemd-devel pdf2svg java-25-openjdk-devel junit5 apiguardian\
    v8-314-devel javascriptcoregtk4.1-devel nodejs-devel nodejs-libs\
    nodejs-npm && npm install -g node-addon-api &&\
    sed -i 's/^enable_dl\s*=\s*Off/enable_dl = On/' /etc/php.ini &&\
    useradd $USER -u $UID -m -G users,wheel &&\
    echo "$USER ALL=(ALL:ALL) NOPASSWD:ALL" >> /etc/sudoers &&\
    dnf install -y --setopt=keepcache=1 /tmp/*.rpm && rm /tmp/*.rpm
# TODO 'junit5-platform-console' available from Fedora 45
# TODO 'junit5' on Fedora 44 depends on java-25
#      So we can not use 'java-latest-openjdk-devel'
ARG COOKIE
RUN --mount=type=cache,id=fedora-dnf,target=/var/cache/libdnf5,sharing=locked \
    dnf upgrade -y --refresh --setopt=keepcache=1
ARG SRC DST
COPY --chown=builder $SRC $DST
