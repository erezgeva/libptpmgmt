# SPDX-License-Identifier: LGPL-2.1-or-later
# SPDX-FileCopyrightText: Copyright © 2024 Erez Geva <ErezGeva2@gmail.com>
#
# @author Erez Geva <ErezGeva2@@gmail.com>
# @copyright © 2024 Erez Geva
#
# RPM specification file for libchrony
###############################################################################
Name:           libchrony
Version:        0.2.0
Release:        1%{?dist}
URL:            https:://gitlab.com/%{bname}/%{name}
BuildRequires:  autoconf m4 automake libtool
Source0:        https://gitlab.com/%%{bname}/%%{name}/-/archive/%%{ver}/%%{name}-%%{ver}.tar.bz2
License:        LGPL-2.1-or-later
Summary:        A C library for monitoring chronyd
%description
communicates with chronyd directly over Unix domain or UDP socket.

%define bname   chrony
%define ver     0.2

Provides:       %{name}-static = %{version}-%{release}

%package        devel
Summary:        Development files for libchrony Library
Requires:       %{name}%{?_isa} = %{version}-%{release}
%description    devel
communicates with chronyd directly over Unix domain or UDP socket.

%prep
%setup -q

%build
%make_build libdir=%{_libdir} includedir=%{_includedir}

%install
%make_install libdir=%{_libdir} includedir=%{_includedir}

%files
%{_libdir}/%{name}.so.*

%files devel
%{_includedir}/*
%{_libdir}/%{name}.a
%{_libdir}/%{name}.so
%{_libdir}/pkgconfig/%{name}.pc

%changelog

* Wed Sep 10 2025 MLichvar@redhat.com 0.2.0-1
- Hide client socket to mitigate unsafe permissions change

* Tue Feb 25 2025 MLichvar@redhat.com 0.1.0-1
- First version.
