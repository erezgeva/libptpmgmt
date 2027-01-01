# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: Copyright © 2022 Erez Geva <ErezGeva2@gmail.com>
#
# @file
# @brief configuration
#
# @author Erez Geva <ErezGeva2@@gmail.com>
# @copyright © 2022 Erez Geva
#
#----------------------------------------------------------------

AC_COPYRIGHT([Copyright © 2022 Erez Geva])
AC_PREREQ([2.71])
m4_define([ptpm_VER],
          m4_esyscmd_s([. ./tools/version && printf '%s' "$ver_maj.$ver_min"]))
AC_INIT([libptpmgmt], m4_defn([ptpm_VER]), [],
        [libptpmgmt-]m4_defn([ptpm_VER]),
        [https://libptpmgmt.nwtime.org])
m4_define([ptpm_dqt], m4_esyscmd_s([printf '"']))

#----------------------------------------------------------------
# Start
AC_CONFIG_FILES([defs.mk])
dnl Unique file to verify we use the proper folder for source
AC_CONFIG_SRCDIR([src/mngIds.m4])
AC_CONFIG_MACRO_DIRS([m4])
AC_CANONICAL_BUILD
AC_CANONICAL_HOST
AC_LANG([C++])
AC_PROG_GREP
AC_PROG_EGREP
AC_PROG_FGREP
AC_PROG_SED
AC_ARG_VAR([AR], [Build static libraries archive tool])
AC_PROG_AR
# runs the C preprocessor
AC_PROG_CPP
AC_PROG_MAKE_SET

#----------------------------------------------------------------
# Macros

dnl Pipes to clean output
AC_DEFUN([PTPM_DUMP_OUT], [>/dev/null])
AC_DEFUN([PTPM_DUMP_ERR], [2>/dev/null])
AC_DEFUN([PTPM_DUMP_ALL], [>/dev/null 2>&1])
dnl Basic conditions
AC_DEFUN([PTPM_VAR_SET_TEST], [test -n "${$1}"])
AC_DEFUN([PTPM_VAR_EMPTY_TEST], [test -z "${$1}"])
AC_DEFUN([PTPM_VAR_TEST], [test "x${$1}" = x$2])
AC_DEFUN([PTPM_VAR_ELSE_TEST], [test "x${$1}" != x$2])
AC_DEFUN([PTPM_FILE_TEST], [test -r $1])
AC_DEFUN([PTPM_NOT_FILE_TEST], [test ! -r $1])
AC_DEFUN([PTPM_NOT_EXR_TEST], [test ! -x $1])
AC_DEFUN([PTPM_DIR_TEST], [test -d $1])
AC_DEFUN([PTPM_SYMBOLIC_LINK_TEST], [test -h $1])
AC_DEFUN([PTPM_GREATER_OR_EQUAL_TEST], [test ${$1} -ge $2])
AC_DEFUN([PTPM_IN_RANGE], [ { test ${$1} -ge $2 && test ${$1} -le $3 ; } ])
AC_DEFUN([PTPM_GREP_TEST],
         [AS_ECHO_N(["${$1}"]) | $GREP $2 PTPM_DUMP_ALL])
AC_DEFUN([PTPM_NOT_GREP_TEST],
         [AS_ECHO_N(["${$1}"]) | $GREP -v $2 PTPM_DUMP_ALL])
AC_DEFUN([PTPM_NOT_IN_LIST_TEST],
         [AS_ECHO_N([" ${$2} "]) | $GREP -v " ${$1} " PTPM_DUMP_ALL])
dnl Source shell script
AC_DEFUN([PTPM_SOURCE], [. $1])
dnl Similar to AS_VAR_SET_IF except to set and empty
AC_DEFUN([PTPM_VAR_SET_IF],
         [AS_IF([PTPM_VAR_SET_TEST([$1])], [$2], [$3])])
dnl Not AS_VAR_SET_IF, Variable is empty
AC_DEFUN([PTPM_VAR_EMPTY_IF],
         [AS_IF([PTPM_VAR_EMPTY_TEST([$1])], [$2], [$3])])
dnl AS_VAR_IF condition is PTPM_VAR_TEST
dnl Not AS_VAR_IF, Variable value is different
AC_DEFUN([PTPM_VAR_ELSE_IF],
         [AS_IF([PTPM_VAR_ELSE_TEST([$1], [$2])], [$3], [$4])])
dnl Test for file exist
AC_DEFUN([PTPM_FILE_IF],
         [AS_IF([PTPM_FILE_TEST([$1])], [$2], [$3])])
dnl Test for file not exist
AC_DEFUN([PTPM_NOT_FILE_IF],
         [AS_IF([PTPM_NOT_FILE_TEST([$1])], [$2], [$3])])
dnl Test for folder exist
AC_DEFUN([PTPM_DIR_IF],
         [AS_IF([PTPM_DIR_TEST([$1])], [$2], [$3])])
dnl general
AC_DEFUN([PTPM_VAR_SED_COPY],
         [AS_VAR_SET([$1],
                     ["`AS_ECHO_N(["${$2}"]) | $SED $3 PTPM_DUMP_ERR`"])])
dnl Leave only full pathes and replace seperator with space
AC_DEFUN([PTPM_VAR_SPLIT_ABS_DIRS],
         [PTPM_VAR_SED_COPY([$1],
                            [$2],
                            [['s%:[^/][^:]*%%g;s%^[^/][^:]*%%;s%:% %g']])])
AC_DEFUN([PTPM_VAR_GREP_FILE_DIR],
         [AS_VAR_SET([$1],
                     ["`$2 PTPM_DUMP_ERR | $GREP '\/$3$' | head -1 | $SED 's%/$3%%'`"])])
AC_DEFUN([PTPM_MSG_RESULT],
         [AS_IF([PTPM_VAR_EMPTY_TEST([$1])], [AC_MSG_RESULT([not found])],
         [AC_MSG_RESULT([${$1}])])])
AC_DEFUN([PTPM_BASENAME],
         [AS_VAR_SET([$1], ["`expr "X$2" : 'X.*/\(.*\)'`"])])
AC_DEFUN([PTPM_CROSS],
         [AS_IF([PTPM_VAR_TEST([cross_compiling], ['yes']) &&\
                 PTPM_GREP_TEST([$1], ["$build_cpu"])],
         [PTPM_VAR_SED_COPY([$1], [$1], ["s%$build_cpu%$host_cpu%g"])])])
AC_DEFUN([PTPM_FOR],
         [for $1 in $2
          do :
          $3
          done])
AC_DEFUN([PTPM_FOR_BREAK], [break $1])
AC_DEFUN([PTPM_LOOP_RANGE],
         [AS_VAR_SET([$1], [$2])
          while :
          do $5
          AS_VAR_IF([$1], [$4], [break])
          AS_VAR_ARITH([$1], [${$1} + $3])
          done])
AC_DEFUN([PTPM_COUNT_WORDS],
         [AS_VAR_SET([$1], [0])
          PTPM_FOR([$2], [$3],
                   [AS_VAR_ARITH([$1], [${$1} + 1])])])
AC_DEFUN([PTPM_LIB_PKG_CONFIG],
         [AS_IF([PTPM_VAR_SET_TEST([PKG_CONFIG]) &&\
                $PKG_CONFIG --exists $2],
                [AS_VAR_SET([$1_INC_FLAGS],
                            ["`$PKG_CONFIG --cflags $2 PTPM_DUMP_ERR`"])
                 AS_VAR_SET([$1_LIB_FLAGS],
                            ["`$PKG_CONFIG --libs $2 PTPM_DUMP_ERR`"])])])
AC_DEFUN([PTPM_VAR_PKG_CONFIG],
         [AS_IF([PTPM_VAR_SET_TEST([PKG_CONFIG]) &&\
                $PKG_CONFIG --exists $3],
                [AS_VAR_SET([$1],
                            ["`$PKG_CONFIG --variable=$2 $3 PTPM_DUMP_ERR`"])])])

#----------------------------------------------------------------
# Compilers and basic tools

dnl Disable probing any '-std=' flag to CC
PTPM_FOR([d], [89 99 11 23],
         [AS_VAR_SET([ac_cv_prog_cc_c$d], [no])])
AC_PROG_CC
AC_PROG_CXX
dnl Clean CC and CXX from '-std'
AS_IF([PTPM_GREP_TEST([CC], [" -std="])],
      [PTPM_VAR_SED_COPY([CC], [CC], ['s% -std=.*%%'])])
AS_IF([PTPM_GREP_TEST([CXX], [" -std="])],
      [PTPM_VAR_SED_COPY([CXX], [CXX], ['s% -std=.*%%'])])
AS_VAR_SET([USE_CXX_MAIN], [11])
AC_ARG_WITH([cpp-std],
            [AS_HELP_STRING([--with-cpp-std=<standard>],
                            [select library main C++ standard @<:@default=11@:>@])],
            [AS_CASE([$withval],
                     dnl Supported C++ standards
                     [14|17|20|23|26|29],
                     [AS_VAR_COPY([USE_CXX_MAIN], [withval])])])
AC_SUBST([USE_CXX_MAIN])
AS_VAR_SET([USE_CXX_GTEST_STD], [17])
AS_VERSION_COMPARE([17], [$USE_CXX_MAIN],
                   [AS_VAR_COPY([USE_CXX_GTEST_STD], [USE_CXX_MAIN])]) dnl above 17
AC_SUBST([USE_CXX_GTEST_STD])
AS_VAR_SET([USE_CXX_NODE_STD], [20])
AS_VERSION_COMPARE([20], [$USE_CXX_MAIN],
                   [AS_VAR_COPY([USE_CXX_NODE_STD], [USE_CXX_MAIN])]) dnl above 20
AC_SUBST([USE_CXX_NODE_STD])
AC_ARG_VAR([INSTALL], [The install tool])
AC_PROG_INSTALL
AC_PROG_MKDIR_P
AC_PROG_LN_S
AC_CHECK_TOOL([CHRPATH], [chrpath])
AC_CHECK_TOOL([PATCHELF], [patchelf])
AC_CHECK_TOOL([MARKDOWN], [markdown])
AC_CHECK_TOOL([TOUCH], [touch])
dnl The command-line JSON processor
AC_CHECK_TOOL([JQ], [jq])
dnl Debian/Ububtu tool
AC_CHECK_TOOL([DPKG], [dpkg])
dnl libtool
LT_INIT

#----------------------------------------------------------------
# Globals

AS_VAR_SET([ptpm_c_include], ['#include'])
AS_VAR_IF([prefix], ['NONE'],
          [AS_VAR_SET([ptpm_prefix], ['/usr'])],
          [AS_VAR_COPY([ptpm_prefix], [prefix])])
AS_IF([PTPM_VAR_TEST([exec_prefix], ['NONE']) ||\
       PTPM_VAR_TEST([prefix], ['NONE'])],
      [AS_VAR_SET([ptpm_n1], ['${exec_prefix}'])
       AS_VAR_SET([ptpm_n2], ['${prefix}'])
       PTPM_VAR_SED_COPY([ptpm_libdir], [libdir],
                         ["s%$ptpm_n1%$ptpm_prefix%;s%$ptpm_n2%$ptpm_prefix%"])
       PTPM_VAR_SED_COPY([ptpm_libexecdir], [libexecdir],
                         ["s%$ptpm_n1%$ptpm_prefix%;s%$ptpm_n2%$ptpm_prefix%"])
       PTPM_VAR_SED_COPY([ptpm_includedir], [includedir],
                         ["s%$ptpm_n1%$ptpm_prefix%;s%$ptpm_n2%$ptpm_prefix%"])],
      [AS_VAR_COPY([ptpm_libdir], [libdir])
       AS_VAR_COPY([ptpm_libexecdir], [libexecdir])
       AS_VAR_COPY([ptpm_includedir], [includedir])])
AS_VAR_SET([ptpm_libdir], ["`eval "AS_ECHO_N([$ptpm_libdir])"`"])
AS_VAR_SET([ptpm_libexecdir], ["`eval "AS_ECHO_N([$ptpm_libexecdir])"`"])
AS_VAR_SET([ptpm_includedir], ["`eval "AS_ECHO_N([$ptpm_includedir])"`"])
AS_VAR_COPY([ptpm_lib_dirs], [ptpm_libdir])
dnl common locations for libraries
PTPM_FOR([d], [$ptpm_libexecdir /usr/lib /usr/local/lib /opt/local/lib],
         [PTPM_VAR_ELSE_IF([ptpm_libdir], ["$d"],
                           [AS_VAR_APPEND([ptpm_lib_dirs], [" $d"])])])
AS_VAR_COPY([ptpm_include_dirs], [ptpm_includedir])
dnl compiler own headers folders
AS_VAR_SET([ptpm_cc_include],
           [`$CC -E -Wp,-v -xc /dev/null 2>&1 | $GREP '^\s*/'`])
dnl common locations for headers
PTPM_FOR([d],
         [/usr/include /usr/local/include /opt/local/include $ptpm_cc_include],
         [AS_IF([PTPM_NOT_IN_LIST_TEST([d], [ptpm_include_dirs])],
                [AS_VAR_APPEND([ptpm_include_dirs], [" $d"])])])
AS_VAR_COPY([ptpm_keep_cppflags], [CPPFLAGS])
AS_VAR_COPY([ptpm_keep_ldflags], [LDFLAGS])
AS_VAR_COPY([ptpm_keep_libs], [LIBS])

#----------------------------------------------------------------
# Tools

dnl Try first the CommonMark with GitHub Flavored
AC_CHECK_TOOL([CMARK], [cmark-gfm])
dnl Else use the original CommonMark convert tool
PTPM_VAR_EMPTY_IF([CMARK],
                  [AC_CHECK_TOOL([CMARK], [cmark])])

AC_CHECK_TOOL([DATE], [date])
PTPM_VAR_SET_IF([DATE],
                [AS_VAR_SET([ptpm_date], ["`$DATE "+%s"`"])
                 AS_VAR_IF([ptpm_date], ['%s'], [AS_UNSET([DATE])])])

AS_UNSET([ptpm_astylever])
AS_UNSET([ptpm_doxygenver])
AS_UNSET([PKG_CONFIG_DIR])
AS_UNSET([ASTYLE_MINVER])
AS_UNSET([DOXYGEN_MINVER])
AS_UNSET([CPPCHECK_OPT_BASE])

AC_CHECK_TOOLS([M4], [m4 autom4te])
AC_CHECK_TOOLS([CTAGS], [ctags ctags-exuberant])
AC_CHECK_TOOL([READLINK], [readlink])
AC_CHECK_TOOL([LDD], [ldd])
AC_ARG_VAR([PKG_CONFIG],
           [Tool to fetch system dependency for configuring for building])
AC_CHECK_TOOL([PKG_CONFIG], [pkg-config])
PTPM_VAR_SET_IF([PKG_CONFIG],
    [PTPM_FOR([d],
          [`$PKG_CONFIG --variable pc_path pkg-config |\
            $SED 's%:% %g' PTPM_DUMP_ERR`],
          [PTPM_CROSS([d])
           AS_IF([PTPM_GREP_TEST([d], ["^$ptpm_libdir"])],
                 [AS_VAR_COPY([PKG_CONFIG_DIR], [d])
                  PTPM_FOR_BREAK])])])
AC_CHECK_TOOL([ASTYLE], [astyle])
AC_MSG_CHECKING([for astyle version])
PTPM_VAR_SET_IF([ASTYLE],
      [PTPM_FOR([d], [`$ASTYLE -V PTPM_DUMP_ERR`])
       AS_VAR_COPY([ptpm_astylever], [d])])
PTPM_MSG_RESULT([ptpm_astylever])
AC_MSG_CHECKING([for astyle minimum version])
AS_VERSION_COMPARE([3.1], [$ptpm_astylever],
                   [AS_VAR_COPY([ASTYLE_MINVER], [ptpm_astylever])], dnl above 3.1
                   [AS_VAR_COPY([ASTYLE_MINVER], [ptpm_astylever])]) dnl equal 3.1

dnl version 3.3 add some changes, we will use in the future
AS_VERSION_COMPARE([3.2], [$ptpm_astylever],
                   [AS_UNSET([ASTYLE_MINVER])]) dnl above 3.2

PTPM_MSG_RESULT([ASTYLE_MINVER])
AC_CHECK_TOOL([CPPCHECK], [cppcheck])
PTPM_VAR_SET_IF([CPPCHECK],
      dnl Ignore C error pre-compile
      [AS_VAR_SET([CPPCHECK_OPT_BASE],
                  ["--suppress=preprocessorErrorDirective"])
       dnl Save en empty conftest.cpp
       AC_LANG_CONFTEST([AC_LANG_SOURCE])
       dnl Use exhaustive checking, support in new cppcheck version
       AS_IF([$CPPCHECK --check-level=exhaustive conftest.cpp PTPM_DUMP_ALL],
             [AS_VAR_SET([CPPCHECK_OPT_BASE],
                         ["$CPPCHECK_OPT_BASE --check-level=exhaustive"])])])
AC_CHECK_TOOL([DOXYGEN], [doxygen])
AC_MSG_CHECKING([for doxygen version])
PTPM_VAR_SET_IF([DOXYGEN],
      [AS_VAR_SET([ptpm_doxygenver], ["`$DOXYGEN -v PTPM_DUMP_ERR`"])])
PTPM_MSG_RESULT([ptpm_doxygenver])
AC_MSG_CHECKING([for doxygen minimum version])
AS_VERSION_COMPARE([1.8], [$ptpm_doxygenver],
                   dnl above 1.8
                   [AS_VAR_COPY([DOXYGEN_MINVER], [ptpm_doxygenver])],
                   dnl equal 1.8
                   [AS_VAR_COPY([DOXYGEN_MINVER], [ptpm_doxygenver])])
PTPM_MSG_RESULT([DOXYGEN_MINVER])
AC_CHECK_TOOL([DOTTOOL], [dot])
AC_CHECK_TOOL([EPSTOPDF_TOOL], [epstopdf])
AC_CHECK_TOOL([VALGRIND], [valgrind])
AC_CHECK_TOOL([PANDOC], [pandoc])
AC_CHECK_TOOL([PDF2SVG], [pdf2svg])

AC_SUBST([PKG_CONFIG_DIR])
AC_SUBST([ASTYLE_MINVER])
AC_SUBST([DOXYGEN_MINVER])
AC_SUBST([CPPCHECK_OPT_BASE])

#----------------------------------------------------------------
# Compilation
AS_UNSET([USE_CROSS_COMPILE])
AS_UNSET([USE_CLANG_CPP_COMPILE])
AS_UNSET([USE_CLANG_C_COMPILE])
AS_UNSET([CC_VERSION])
AS_UNSET([CXX_VERSION])
AS_UNSET([CXX_COLOR_USE])
AS_UNSET([CXX_COLOR_NONE])
AS_UNSET([CXXFLAGS_PMC])
AS_UNSET([USE_ENDIAN])
AS_UNSET([HAVE_NETINET_IN_H])
AS_UNSET([HAVE_SYS_UN_H])
AS_UNSET([HAVE_GETOPT_H])
AS_UNSET([HAVE_SYS_TYPES_H])
AS_UNSET([HAVE_UNISTD_H])
AS_UNSET([HAVE_STDBOOL_H])
AS_UNSET([HAVE_STDIO_H])
AS_UNSET([HAVE_STRING_H])
AS_UNSET([HAVE_STDINT_H])

AC_ARG_WITH([pmc-flags],
            [AS_HELP_STRING([--with-pmc-flags=flags],
                            [compilation flags for pmc tool])],
            [AS_VAR_COPY([CXXFLAGS_PMC], [withval])])

AS_IF([PTPM_GREP_TEST([CXX], ['clang'])],
      [AS_VAR_SET([USE_CLANG_CPP_COMPILE], ['use_clang'])])
AS_IF([PTPM_GREP_TEST([CC], ['clang'])],
      [AS_VAR_SET([USE_CLANG_C_COMPILE], ['use_clang'])])

AS_VAR_SET([CC_VERSION], ["`$CC -dumpversion PTPM_DUMP_ERR`"])
AS_VAR_SET([CXX_VERSION], ["`$CXX -dumpversion PTPM_DUMP_ERR`"])

AC_MSG_CHECKING([for cross compilation])
AS_VAR_IF([cross_compiling], ['yes'],
      [AS_VAR_SET([USE_CROSS_COMPILE], ['true'])])
PTPM_MSG_RESULT([USE_CROSS_COMPILE])

AC_MSG_CHECKING([compiler support colors])
dnl https://gcc.gnu.org/onlinedocs/gcc/Diagnostic-Message-Formatting-Options.html
AS_VAR_SET([ptpm_color], ['-fdiagnostics-color=always'])
AS_VAR_SET([ptpm_color_none], ['-fno-diagnostics-color'])
AS_VAR_APPEND([CPPFLAGS], [" $ptpm_color"])

AC_COMPILE_IFELSE(
   [AC_LANG_PROGRAM],
   [AS_VAR_COPY([CXX_COLOR_USE], [ptpm_color])
    AS_VAR_COPY([CXX_COLOR_NONE], [ptpm_color_none])])
dnl https://clang.llvm.org/docs/UsersManual.html
PTPM_VAR_EMPTY_IF([CXX_COLOR_USE],
      [AS_VAR_SET([ptpm_color], ['-fcolor-diagnostics'])
       AS_VAR_SET([ptpm_color_none], ['-fno-color-diagnostics'])
       AS_VAR_APPEND([CPPFLAGS], [" $ptpm_color"])
       AC_COMPILE_IFELSE(
          [AC_LANG_PROGRAM],
          [AS_VAR_COPY([CXX_COLOR_USE], [ptpm_color])
           AS_VAR_COPY([CXX_COLOR_NONE], [ptpm_color_none])])])

PTPM_MSG_RESULT([CXX_COLOR_USE])
dnl Restore C++ compiler flags
AS_VAR_COPY([CPPFLAGS], [ptpm_keep_cppflags])

dnl POSIX/GNU headers included by inner source code
AC_CHECK_INCLUDES_DEFAULT
AC_CHECK_HEADERS([byteswap.h dirent.h dlfcn.h endian.h fcntl.h pwd.h poll.h
   sys/ioctl.h sys/select.h sys/socket.h sys/time.h sys/timex.h
   net/if.h arpa/inet.h netinet/in.h stdint.h syslog.h unistd.h])
AC_HEADER_STDBOOL
AC_FUNC_STRERROR_R
AC_FUNC_ERROR_AT_LINE
AC_FUNC_MALLOC
AC_FUNC_REALLOC
AC_CHECK_FUNCS([strtok_r strtok_s strnlen_s strerror_s strerrorlen_s
   strerrorname_np strerrordesc_np atexit clock_gettime floor memset
   pow realpath socket strcasecmp strchr strdup strerror strrchr strtol
   strtoul strtoumax])
AC_TYPE_INT16_T
AC_TYPE_INT32_T
AC_TYPE_INT64_T
AC_TYPE_INT8_T
AC_TYPE_MODE_T
AC_TYPE_PID_T
AC_TYPE_SIZE_T
AC_TYPE_SSIZE_T
AC_TYPE_UID_T
AC_TYPE_UINT16_T
AC_TYPE_UINT32_T
AC_TYPE_UINT64_T
AC_TYPE_UINT8_T
AC_CHECK_TYPES([ptrdiff_t])
AC_C_INLINE
AC_CONFIG_HEADERS([src/config.h])

dnl POSIX/GNU headers included by library public headers
AC_CHECK_HEADER([stdint.h], [AS_VAR_SET([HAVE_STDINT_H], [1])])
AC_CHECK_HEADER([string.h], [AS_VAR_SET([HAVE_STRING_H], [1])])
AC_CHECK_HEADER([stdio.h], [AS_VAR_SET([HAVE_STDIO_H], [1])])
AC_CHECK_HEADER([stdbool.h], [AS_VAR_SET([HAVE_STDBOOL_H], [1])])
AC_CHECK_HEADER([unistd.h], [AS_VAR_SET([HAVE_UNISTD_H], [1])])
AC_CHECK_HEADER([sys/types.h], [AS_VAR_SET([HAVE_SYS_TYPES_H], [1])])
AC_CHECK_HEADER([sys/un.h], [AS_VAR_SET([HAVE_SYS_UN_H], [1])])
AC_CHECK_HEADER([netinet/in.h], [AS_VAR_SET([HAVE_NETINET_IN_H], [1])])
AC_CHECK_HEADER([getopt.h], [AS_VAR_SET([HAVE_GETOPT_H], [1])])

AC_C_BIGENDIAN([AS_VAR_SET([USE_ENDIAN], ['big'])],
               [AS_VAR_SET([USE_ENDIAN], ['little'])],
               [AS_VAR_SET([USE_ENDIAN], ['unknown'])],
               [AS_VAR_SET([USE_ENDIAN], ['universal'])])

AC_SUBST([USE_CROSS_COMPILE])
AC_SUBST([USE_CLANG_CPP_COMPILE])
AC_SUBST([USE_CLANG_C_COMPILE])
AC_SUBST([CC_VERSION])
AC_SUBST([CXX_VERSION])
AC_SUBST([CXX_COLOR_USE])
AC_SUBST([CXX_COLOR_NONE])
AC_SUBST([CXXFLAGS_PMC])
AC_SUBST([USE_ENDIAN])
AC_SUBST([HAVE_NETINET_IN_H])
AC_SUBST([HAVE_SYS_UN_H])
AC_SUBST([HAVE_GETOPT_H])
AC_SUBST([HAVE_SYS_TYPES_H])
AC_SUBST([HAVE_UNISTD_H])
AC_SUBST([HAVE_STDBOOL_H])
AC_SUBST([HAVE_STDIO_H])
AC_SUBST([HAVE_STRING_H])
AC_SUBST([HAVE_STDINT_H])

#----------------------------------------------------------------
# Selecting of init systems for Clock Manager proxy

AS_UNSET([USE_SYSTEMD])
AS_UNSET([USE_LSB_INIT])
AS_UNSET([USE_OPENRC])
AS_UNSET([USE_RUNIT])

dnl Install systemd clkmgr-proxy.service, clkmgr-proxy.socket
AC_ARG_ENABLE([systemd],
              [AS_HELP_STRING([--enable-systemd],
                              [Enable installing of systemd unit files])],
              [AS_VAR_COPY([USE_SYSTEMD], [enableval])])

dnl Install LSB init in /etc/init.d/clkmgr-proxy
AC_ARG_ENABLE([lsb-init],
              [AS_HELP_STRING([--enable-lsb-init],
                              [Enable installing of lsb init])],
              [AS_VAR_COPY([USE_LSB_INIT], [enableval])])

dnl Install OpenRC in /etc/init.d/clkmgr-proxy
AC_ARG_ENABLE([openrc],
              [AS_HELP_STRING([--enable-openrc],
                              [Enable installing of openrc init])],
              [AS_VAR_COPY([USE_OPENRC], [enableval])])

dnl OpenRC and LSB init can not coexist
AS_IF([PTPM_VAR_TEST([USE_LSB_INIT], ['yes']) &&\
       PTPM_VAR_TEST([USE_OPENRC], ['yes'])],
      [AC_MSG_ERROR([lsb-init and openrc can not be used together!])])

dnl Install Runit
dnl We use BusyBox default.
dnl Some system link /var/service to /service, which is Runit default.
AC_ARG_WITH([runit],
            [AS_HELP_STRING([--with-runit=path],
                            [Set Runit SVDIR, folder for services])],
            [AS_VAR_COPY([USE_RUNIT], [withval])])

AS_VAR_IF([USE_RUNIT], ['yes'],
          [AS_VAR_SET([USE_RUNIT], ['/var/service'])])

AC_SUBST([USE_SYSTEMD])
AC_SUBST([USE_LSB_INIT])
AC_SUBST([USE_OPENRC])
AC_SUBST([USE_RUNIT])

#----------------------------------------------------------------
# Testing tools
AS_UNSET([ptpm_skip_libsys])
AS_UNSET([HAVE_GTEST_HEADER])
AS_UNSET([GTEST_INC_FLAGS])
AS_UNSET([GTEST_LIB_FLAGS])
AS_UNSET([HAVE_GMOCK_HEADER])
AS_UNSET([HAVE_CRITERION_HEADER])
AS_UNSET([CRITERION_INC_FLAGS])
AS_UNSET([CRITERION_LIB_FLAGS])
AS_UNSET([SKIP_LIBSYS])

AC_ARG_ENABLE([libsys],
              [AS_HELP_STRING([--disable-libsys],
                              [Skip unit tests using libsys.so])],
              [AS_VAR_COPY([ptpm_skip_libsys], [enableval])])

AC_CHECK_HEADER([gtest/gtest.h],
                [AS_VAR_SET([HAVE_GTEST_HEADER], ['gtest/gtest.h'])])
dnl We do not use unit tests with cross compilation
AS_IF([PTPM_VAR_SET_TEST([HAVE_GTEST_HEADER]) &&\
       PTPM_VAR_EMPTY_TEST([USE_CROSS_COMPILE])],
      [PTPM_LIB_PKG_CONFIG([GTEST], [gtest])
       AC_CHECK_LIB([gtest], [main],
                    [PTPM_VAR_EMPTY_IF([GTEST_LIB_FLAGS],
                           [AS_VAR_SET([GTEST_LIB_FLAGS],
                                       ['-lgtest -lpthread'])])],
                    [AS_UNSET([GTEST_LIB_FLAGS])],
                    ["$GTEST_LIB_FLAGS"])])
AC_CHECK_HEADER([gmock/gmock.h],
                [AS_VAR_SET([HAVE_GMOCK_HEADER], ['gmock/gmock.h'])])

AC_CHECK_HEADER([criterion/criterion.h],
                [AS_VAR_SET([HAVE_CRITERION_HEADER], ['criterion/criterion.h'])])
AC_COMPILE_IFELSE(
   [AC_LANG_PROGRAM([
       $ptpm_c_include <stdint.h>
       $ptpm_c_include <$HAVE_CRITERION_HEADER>
       $ptpm_c_include <criterion/new/assert.h>
       $ptpm_c_include <criterion/new/memory.h>])],
   [AS_VAR_SET([HAVE_CRITERION_HEADER],
       ["stdint.h $HAVE_CRITERION_HEADER"])
    AS_VAR_APPEND([HAVE_CRITERION_HEADER],
       [" criterion/new/assert.h criterion/new/memory.h"])])
dnl We do not use unit test with cross compilation
AS_IF([PTPM_VAR_SET_TEST([HAVE_CRITERION_HEADER]) &&\
       PTPM_VAR_EMPTY_TEST([USE_CROSS_COMPILE])],
      [PTPM_LIB_PKG_CONFIG([CRITERION], [criterion])
       AC_CHECK_LIB([criterion], [main],
                    [PTPM_VAR_EMPTY_IF([CRITERION_LIB_FLAGS],
                           [AS_VAR_SET([CRITERION_LIB_FLAGS],
                                       ['-lcriterion'])])],
                    [AS_UNSET([CRITERION_LIB_FLAGS])],
                    ["$CRITERION_LIB_FLAGS"])])

dnl libsys is design after GNU libc, it breaks with clang
AS_VAR_IF([ptpm_skip_libsys], ['no'],
      [AS_VAR_SET([SKIP_LIBSYS], [1])])

AC_SUBST([HAVE_GTEST_HEADER])
AC_SUBST([GTEST_INC_FLAGS])
AC_SUBST([GTEST_LIB_FLAGS])
AC_SUBST([HAVE_GMOCK_HEADER])
AC_SUBST([HAVE_CRITERION_HEADER])
AC_SUBST([CRITERION_INC_FLAGS])
AC_SUBST([CRITERION_LIB_FLAGS])
AC_SUBST([SKIP_LIBSYS])

#----------------------------------------------------------------
# Address Sanitizer libraries
AS_UNSET([ASAN_LIBS])

AS_VAR_SET([ptpm_san], [m4_defn([ptpm_dqt])m4_map_args_w([address
            pointer-compare pointer-subtract undefined leak],
            [-fsanitize=], [], [ ])m4_defn([ptpm_dqt])])

AS_VAR_APPEND([CPPFLAGS], [" $ptpm_san"])
AS_VAR_APPEND([LDFLAGS], [" $ptpm_san"])

AC_MSG_CHECKING([for Address Sanitizer libraries])
AC_LINK_IFELSE(
   [AC_LANG_PROGRAM],
   [AS_VAR_SET([ASAN_LIBS],
               ["`$LDD conftest$EXEEXT | $GREP 'san.so' |\
                  $SED 's%=>.*%%;s%\n%%' | tr '\n' ' ' PTPM_DUMP_ERR`"])
    AC_MSG_RESULT([$ASAN_LIBS])],
   [AC_MSG_RESULT([no])])

dnl Restore C++ compiler and linker flags
AS_VAR_COPY([CPPFLAGS], [ptpm_keep_cppflags])
AS_VAR_COPY([LDFLAGS], [ptpm_keep_ldflags])

AC_SUBST([ASAN_LIBS])

#----------------------------------------------------------------
# HMAC libraries
AS_UNSET([HAVE_SSL_HEADER])
AS_UNSET([SSL_INC_FLAGS])
AS_UNSET([SSL_LIB_FLAGS])
AS_UNSET([HAVE_GCRYPT_HEADER])
AS_UNSET([GCRYPT_INC_FLAGS])
AS_UNSET([GCRYPT_LIB_FLAGS])
AS_UNSET([HAVE_GNUTLS_HEADER])
AS_UNSET([GNUTLS_INC_FLAGS])
AS_UNSET([GNUTLS_LIB_FLAGS])
AS_UNSET([HAVE_NETTLE_HEADER])
AS_UNSET([NETTLE_INC_FLAGS])
AS_UNSET([NETTLE_LIB_FLAGS])

AC_CHECK_HEADER([openssl/crypto.h], [AS_VAR_SET([HAVE_SSL_HEADER], [1])])
PTPM_VAR_SET_IF([HAVE_SSL_HEADER],
      [PTPM_LIB_PKG_CONFIG([SSL], [libcrypto])
       AC_CHECK_LIB([crypto], [main],
                    [PTPM_VAR_EMPTY_IF([SSL_LIB_FLAGS],
                           [AS_VAR_SET([SSL_LIB_FLAGS], ['-lcrypto'])])],
                    [AS_UNSET([HAVE_SSL_HEADER])])
       PTPM_CROSS([SSL_INC_FLAGS])
       PTPM_CROSS([SSL_LIB_FLAGS])])

AC_CHECK_HEADER([gcrypt.h], [AS_VAR_SET([HAVE_GCRYPT_HEADER], [1])])
PTPM_VAR_SET_IF([HAVE_GCRYPT_HEADER],
      [PTPM_LIB_PKG_CONFIG([GCRYPT], [libgcrypt])
       AC_CHECK_LIB([crypto], [main],
                    [PTPM_VAR_EMPTY_IF([GCRYPT_LIB_FLAGS],
                           [AS_VAR_SET([GCRYPT_LIB_FLAGS], ['-lgcrypt'])])],
                    [AS_UNSET([HAVE_GCRYPT_HEADER])])
       PTPM_CROSS([GCRYPT_INC_FLAGS])
       PTPM_CROSS([GCRYPT_LIB_FLAGS])])

AC_CHECK_HEADER([gnutls/crypto.h], [AS_VAR_SET([HAVE_GNUTLS_HEADER], [1])])
PTPM_VAR_SET_IF([HAVE_GNUTLS_HEADER],
      [PTPM_LIB_PKG_CONFIG([GNUTLS], [gnutls])
       AC_CHECK_LIB([gnutls], [gnutls_global_init],
                    [PTPM_VAR_EMPTY_IF([GNUTLS_LIB_FLAGS],
                           [AS_VAR_SET([GNUTLS_LIB_FLAGS], ['-lgnutls'])])],
                    [AS_UNSET([HAVE_GNUTLS_HEADER])])
       PTPM_CROSS([GNUTLS_INC_FLAGS])
       PTPM_CROSS([GNUTLS_LIB_FLAGS])])

AC_CHECK_HEADER([nettle/hmac.h], [AS_VAR_SET([HAVE_NETTLE_HEADER], [1])])
PTPM_VAR_SET_IF([HAVE_NETTLE_HEADER],
      [PTPM_LIB_PKG_CONFIG([NETTLE], [nettle])
       AC_CHECK_LIB([nettle], [main],
                    [PTPM_VAR_EMPTY_IF([NETTLE_LIB_FLAGS],
                           [AS_VAR_SET([NETTLE_LIB_FLAGS], ['-lnettle'])])],
                    [AS_UNSET([HAVE_NETTLE_HEADER])])
       PTPM_CROSS([NETTLE_INC_FLAGS])
       PTPM_CROSS([NETTLE_LIB_FLAGS])])

AC_SUBST([HAVE_SSL_HEADER])
AC_SUBST([SSL_INC_FLAGS])
AC_SUBST([SSL_LIB_FLAGS])
AC_SUBST([HAVE_GCRYPT_HEADER])
AC_SUBST([GCRYPT_INC_FLAGS])
AC_SUBST([GCRYPT_LIB_FLAGS])
AC_SUBST([HAVE_GNUTLS_HEADER])
AC_SUBST([GNUTLS_INC_FLAGS])
AC_SUBST([GNUTLS_LIB_FLAGS])
AC_SUBST([HAVE_NETTLE_HEADER])
AC_SUBST([NETTLE_INC_FLAGS])
AC_SUBST([NETTLE_LIB_FLAGS])

#----------------------------------------------------------------
# Version
AS_UNSET([PACKAGE_VERSION_MAJ])
AS_UNSET([PACKAGE_VERSION_MIN])
AS_UNSET([PACKAGE_VERSION_VAL])

AC_MSG_CHECKING([for package version string])
PTPM_MSG_RESULT([PACKAGE_VERSION])
PTPM_SOURCE([./tools/version])
AC_MSG_CHECKING([for package version major])
AS_VAR_COPY([PACKAGE_VERSION_MAJ], [ver_maj])
PTPM_MSG_RESULT([PACKAGE_VERSION_MAJ])
AC_MSG_CHECKING([for package version minor])
AS_VAR_COPY([PACKAGE_VERSION_MIN], [ver_min])
PTPM_MSG_RESULT([PACKAGE_VERSION_MIN])
AC_MSG_CHECKING([for package version value])
AS_VAR_SET([PACKAGE_VERSION_VAL], ["`printf '0x%.2x%.2x' $ver_maj $ver_min`"])
PTPM_MSG_RESULT([PACKAGE_VERSION_VAL])
AC_SUBST([PACKAGE_VERSION_MAJ])
AC_SUBST([PACKAGE_VERSION_MIN])
AC_SUBST([PACKAGE_VERSION_VAL])

#----------------------------------------------------------------
# Automake flags
AS_UNSET([ptpm_use_deps])
AS_UNSET([ptpm_disable_silent])
AS_UNSET([USE_DEPS])
AS_UNSET([DO_VERBOSE])

AC_ARG_ENABLE([dependency-tracking],
              [AS_HELP_STRING([--disable-dependency-tracking],
                              [Skip creating dependencies durig build])],
              [AS_VAR_COPY([ptpm_use_deps], [enableval])])
AC_ARG_ENABLE([silent-rules],
              [AS_HELP_STRING([--disable-silent-rules], [use verbose output])],
              [AS_VAR_COPY([ptpm_disable_silent], [enableval])])
AC_ARG_ENABLE([maintainer-mode],
              [AS_HELP_STRING([--enable-maintainer-mode], [ignored])])

PTPM_VAR_ELSE_IF([ptpm_use_deps], ['no'],
                 [AS_VAR_SET([USE_DEPS], [1])])
AS_VAR_IF([ptpm_disable_silent], ['no'],
          [AS_VAR_SET([DO_VERBOSE], ['true'])])

AC_SUBST([USE_DEPS])
AC_SUBST([DO_VERBOSE])

#----------------------------------------------------------------
# Clock Manager
AS_UNSET([SKIP_CLKMGR])
AS_UNSET([HAVE_LIBCHRONY_HEADER])
AS_UNSET([CHRONY_LIB_FLAGS])
AS_UNSET([CHRONY_INC_FLAGS])

AC_ARG_ENABLE([clkmgr],
            [AS_HELP_STRING([--disable-clkmgr], [Skip Clock Manager build])],
            [AS_VAR_COPY([ptpm_with_clkmgr], [enableval])])

AS_VAR_IF([ptpm_with_clkmgr], ['no'],
          [AS_VAR_SET([SKIP_CLKMGR], [1])])

AC_CHECK_HEADER([chrony.h], [AS_VAR_SET([HAVE_LIBCHRONY_HEADER], [1])])
PTPM_VAR_SET_IF([HAVE_LIBCHRONY_HEADER],
          [AS_VAR_SET([CHRONY_LIB_FLAGS], [-lchrony])])

AC_SUBST([SKIP_CLKMGR])
AC_SUBST([HAVE_LIBCHRONY_HEADER])
AC_SUBST([CHRONY_LIB_FLAGS])
AC_SUBST([CHRONY_INC_FLAGS])

#----------------------------------------------------------------
# SWIG
AS_UNSET([ptpm_swigbin])
AS_UNSET([ptpm_with_alllang])
AS_UNSET([ptpm_swigver])
AS_VAR_SET([ptpm_alllang_default], ['no'])
AS_UNSET([SWIG])
AS_UNSET([SWIG_MINVER])
AS_UNSET([SWIG_LIB])

AC_ARG_WITH([swig],
            [AS_HELP_STRING([--without-swig], [Disable swig])]
            [AS_HELP_STRING([--with-swig=path],
                            [Set location of swig executable])],
            [AS_VAR_COPY([ptpm_swigbin], [withval])],
            [AS_VAR_SET([ptpm_swigbin], ['yes'])])

AC_ARG_ENABLE([alllang],
            [AS_HELP_STRING([--disable-alllang], [Disable all languages])],
            [AS_VAR_COPY([ptpm_with_alllang], [enableval])])

AS_VAR_IF([ptpm_swigbin], ['no'],
  [AC_MSG_NOTICE([Disabling swig])],
  [AS_VAR_IF([ptpm_swigbin], ['yes'],
         [AC_CHECK_TOOL([SWIG], [swig])],
         [AS_VAR_COPY([SWIG], [ptpm_swigbin])])
   AC_MSG_CHECKING([for swig version])
   AS_VAR_SET([ptpm_swigver],
              ["`$SWIG -version | $GREP Version | $SED 's%.* %%' PTPM_DUMP_ERR`"])
   PTPM_MSG_RESULT([ptpm_swigver])
   AC_MSG_CHECKING([for swig minimum version])
   AS_VERSION_COMPARE([4.2], [$ptpm_swigver],
                      [AS_VAR_COPY([SWIG_MINVER], [ptpm_swigver])], dnl above 4.2
                      [AS_VAR_COPY([SWIG_MINVER], [ptpm_swigver])]) dnl equal 4.2

   PTPM_MSG_RESULT([SWIG_MINVER])
   AC_MSG_CHECKING([for swig library])
   AS_VAR_SET([SWIG_LIB], ["`$SWIG -swiglib PTPM_DUMP_ERR`"])
   PTPM_MSG_RESULT([SWIG_LIB])
   AS_IF([PTPM_VAR_SET_TEST([SWIG_MINVER]) &&\
          PTPM_VAR_ELSE_TEST([ptpm_with_alllang], ['no'])],
         [AS_VAR_SET([ptpm_alllang_default], ['yes'])])])

AC_MSG_CHECKING([for build wrapper])
PTPM_MSG_RESULT([ptpm_alllang_default])

AC_SUBST([SWIG])
AC_SUBST([SWIG_MINVER])
AC_SUBST([SWIG_LIB])

#----------------------------------------------------------------
# Tcl

dnl Configured parameters
AS_VAR_COPY([ptpm_tclpackage], [ptpm_alllang_default])
AS_UNSET([ptpm_with_tclconfig])
AS_UNSET([ptpm_tclincdir])
dnl Probed parameters
AS_UNSET([ptpm_tclconfig])
AS_UNSET([ptpm_tclver])
AS_UNSET([TCLSH])
AS_UNSET([TCL_MINVER])
AS_UNSET([TCL_INC_FLAGS])
AS_UNSET([TCL_SITE])

AC_ARG_WITH([tcl],
            [AS_HELP_STRING([--without-tcl], [Disable Tcl])]
            [AS_HELP_STRING([--with-tcl=path],
                            [Set location of Tcl package])],
            [AS_VAR_COPY([ptpm_tclpackage], [withval])])
AC_ARG_WITH([tclconfig],
            [AS_HELP_STRING([--with-tclconfig=path],
                            [Set location of tclConfig.sh])],
            [AS_VAR_COPY([ptpm_with_tclconfig], [withval])])
AC_ARG_WITH([tclincl],
            [AS_HELP_STRING([--with-tclincl=path],
                            [Set location of Tcl include directory])],
            [AS_VAR_COPY([ptpm_tclincdir], [withval])])
AC_ARG_WITH([tcllib],
            [AS_HELP_STRING([--with-tcllib=path], [ignored])])

AS_VAR_IF([ptpm_tclpackage], ['no'],
  [AC_MSG_NOTICE([Disabling Tcl])],
  [AC_CHECK_TOOL([TCLSH], [tclsh])
   AC_MSG_CHECKING([for Tcl configuration])

   dnl First check to use --with-tclconfig value
   PTPM_VAR_SET_IF([ptpm_with_tclconfig],
     [PTPM_FILE_IF(["$ptpm_with_tclconfig/tclConfig.sh"],
            [AS_VAR_COPY([ptpm_tclconfig], [ptpm_with_tclconfig])],
            [AC_MSG_ERROR([$with_tcl folder does not contain tclConfig.sh])])])
   PTPM_VAR_SET_IF([ptpm_tclincdir],
     [PTPM_DIR_IF(["$ptpm_tclincdir"],
            [AS_VAR_SET([TCL_INC_FLAGS], ["-I$ptpm_tclincdir"])],
            [AC_MSG_ERROR([$ptpm_tclincdir folder for headers does not exist])])])

   dnl Use pkg-config to fetch TCL_INC_FLAGS
   AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_tclconfig]) &&\
          PTPM_VAR_EMPTY_TEST([TCL_INC_FLAGS])],
         [PTPM_VAR_SET_IF([TCLSH],
                        [AS_VAR_SET([ptpm_tclver],
                                    [`AS_ECHO_N(['puts $tcl_version']) |\
                                      $TCLSH PTPM_DUMP_ERR`])])
          PTPM_LIB_PKG_CONFIG([TCL], [tcl$ptpm_tclver])
          AS_IF([PTPM_VAR_EMPTY_TEST([TCL_INC_FLAGS]) &&\
                 PTPM_VAR_SET_TEST([ptpm_tclver])],
                [PTPM_LIB_PKG_CONFIG([TCL], [tcl])])])

   dnl Second try find config on TCL libdir
   AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_tclconfig]) &&\
          PTPM_VAR_SET_TEST([TCLSH])],
     [AS_VAR_SET([ptpm_tclconfig],
                 ["`AS_ECHO_N(['puts [[::tcl::pkgconfig get libdir,install]]']) |\
                    $TCLSH PTPM_DUMP_ERR`"])
      PTPM_CROSS([ptpm_tclconfig])
      PTPM_NOT_FILE_IF(["$ptpm_tclconfig/tclConfig.sh"],
                   [AS_UNSET([ptpm_tclconfig])])])

   dnl check in a few common install locations, as last resort
   PTPM_VAR_EMPTY_IF([ptpm_tclconfig],
     [AS_UNSET([ptpm_dirs])
      PTPM_FOR([d], [$ptpm_lib_dirs],
               [AS_VAR_APPEND([ptpm_dirs], [" $d*/ $d*/tcl*/"])])
      PTPM_FOR([d], [$ptpm_dirs],
        [PTPM_FOR([i], [`ls -d -r $d PTPM_DUMP_ERR`],
           [PTPM_FILE_IF(["${i}tclConfig.sh"],
                  [AS_VAR_COPY([ptpm_tclconfig], [i])
                   PTPM_FOR_BREAK])])])])

   dnl Use parameters from tclConfig.sh
   PTPM_VAR_EMPTY_IF([ptpm_tclconfig],
     [AC_MSG_RESULT([no])],
     [AC_MSG_RESULT([found $ptpm_tclconfig/tclConfig.sh])
      PTPM_SOURCE(["$ptpm_tclconfig/tclConfig.sh"])

      dnl Use the tclConfig.sh value
      PTPM_VAR_EMPTY_IF([TCL_INC_FLAGS],
                        [AS_VAR_COPY([TCL_INC_FLAGS], [TCL_INCLUDE_SPEC])])
      dnl Use TCL package folder
      AS_IF([PTPM_VAR_EMPTY_TEST([TCL_INC_FLAGS]) &&\
             PTPM_VAR_ELSE_TEST([ptpm_tclpackage], ['yes'])],
            [PTPM_DIR_IF(["$ptpm_tclpackage/include"],
                         [AS_VAR_SET([TCL_INC_FLAGS],
                                     ["-I$ptpm_tclpackage/include"])])])
      dnl Fall-back and look for tcl headers in common locations
      PTPM_VAR_EMPTY_IF([TCL_INC_FLAGS],
            [PTPM_FOR([d], [$ptpm_include_dirs],
               [PTPM_FILE_IF(["$d/tcl.h"],
                  [AS_VAR_SET([TCL_INC_FLAGS], ["-I$d"])
                   PTPM_FOR_BREAK])
                dnl Header may be inside a tcl folder
                PTPM_FOR([i], [$d/tcl*],
                  [PTPM_FILE_IF(["$i/tcl.h"],
                     [AS_VAR_SET([TCL_INC_FLAGS], ["-I$i"])
                      PTPM_FOR_BREAK([2])])])])])

      dnl We do not need TCL library for linking our TCL wrapper library
      dnl As we do not call any TCL code, only TCL call our library!
      dnl AS_VAR_COPY([TCL_LIB_FLAGS], [TCL_LIB_SPEC])

      PTPM_VAR_EMPTY_IF([ptpm_tclver],
            [AS_VAR_COPY([ptpm_tclver], [TCL_VERSION])])
      PTPM_VAR_SET_IF([TCL_PACKAGE_PATH],
        [PTPM_VAR_SED_COPY([ptpm_tcl_package_path],
                           [TCL_PACKAGE_PATH], ['s%:% %g'])
         PTPM_CROSS([ptpm_tcl_package_path])
         dnl Try first folder under main libdir
         PTPM_FOR([d], [$ptpm_tcl_package_path],
           [AS_IF([PTPM_GREP_TEST([d], ["^$ptpm_libdir"])],
                  [AS_VAR_COPY([TCL_SITE], [d])
                   PTPM_FOR_BREAK])])
         dnl Try first folder with architecture
         PTPM_VAR_EMPTY_IF([TCL_SITE],
           [PTPM_FOR([d], [$ptpm_tcl_package_path],
              [AS_IF([PTPM_GREP_TEST([d], ["$host_cpu"])],
                     [AS_VAR_COPY([TCL_SITE], [d])
                      PTPM_FOR_BREAK])])])
         dnl Try folder which match tclConfig folder
         PTPM_VAR_EMPTY_IF([TCL_SITE],
               [PTPM_FOR([d], [$ptpm_tcl_package_path],
                  [AS_VAR_IF([d], ["^$ptpm_tclconfig"],
                         [AS_VAR_COPY([TCL_SITE], [d])
                         PTPM_FOR_BREAK])])])
         dnl Just take the first folder as fall-back
         PTPM_VAR_EMPTY_IF([TCL_SITE],
               [PTPM_FOR([d], [$ptpm_tcl_package_path],
                  [AS_VAR_COPY([TCL_SITE], [d])
                   PTPM_FOR_BREAK])])])])

   AC_MSG_CHECKING([for Tcl version])
   PTPM_VAR_SET_IF([ptpm_tclver],
         [AS_VERSION_COMPARE([8.0], [$ptpm_tclver],
                             dnl above 8.0
                             [AS_VAR_COPY([TCL_MINVER], [ptpm_tclver])],
                             dnl equal 8.0
                             [AS_VAR_COPY([TCL_MINVER], [ptpm_tclver])])])
   PTPM_MSG_RESULT([TCL_MINVER])
   AC_MSG_CHECKING([for Tcl header files])
   PTPM_MSG_RESULT([TCL_INC_FLAGS])
   AC_MSG_CHECKING([for Tcl package path])
   PTPM_CROSS([TCL_SITE])
   PTPM_MSG_RESULT([TCL_SITE])])

AC_SUBST([TCLSH])
AC_SUBST([TCL_MINVER])
AC_SUBST([TCL_INC_FLAGS])
AC_SUBST([TCL_SITE])

#----------------------------------------------------------------
# Python 3

dnl Configured parameters
AS_VAR_COPY([ptpm_py3bin], [ptpm_alllang_default])
dnl Probed parameters
AS_VAR_SET([ptpm_py3majorver], [0])
AS_UNSET([PY3_BIN])
AS_UNSET([PY3_CFG])
AS_UNSET([PY3_VER])
AS_UNSET([PY3_SITE])
AS_UNSET([PY3_INC_FLAGS])
AS_UNSET([PY3_LIB_FLAGS])
AS_UNSET([PY3_EXT])

AC_ARG_WITH([python3],
            [AS_HELP_STRING([--without-python3], [Disabling Python 3])]
            [AS_HELP_STRING([--with-python3=path],
                            [Set location of Python 3 executable])],
            [AS_VAR_COPY([ptpm_py3bin], [withval])])

AS_VAR_IF([ptpm_py3bin], ['no'],
  [AC_MSG_NOTICE([Disabling python3 probe])],
  [AS_VAR_IF([ptpm_py3bin], ['yes'],
     [AS_VAR_SET([ptpm_py_vers], [3])
      PTPM_LOOP_RANGE([d], [15], [-1], [2],
                      [AS_VAR_APPEND([ptpm_py_vers], [" 3.$d"])])
      PTPM_FOR([d], [$ptpm_py_vers ''],
        [AC_CHECK_TOOL([PY3_BIN], [python$d])
         PTPM_VAR_SET_IF([PY3_BIN],
               [AC_CHECK_TOOL([PY3_CFG], [$PY3_BIN-config])
                PTPM_VAR_SET_IF([PY3_CFG], [PTPM_FOR_BREAK])])])],
     [AS_IF([$ptpm_py3bin --version | $GREP -i Python PTPM_DUMP_ALL],
            [AS_VAR_COPY([PY3_BIN], [ptpm_py3bin])
             AC_CHECK_TOOL([PY3_CFG], [$PY3_BIN-config])],
            [AC_MSG_ERROR([$ptpm_py3bin python tool is unavailable])])])

   PTPM_VAR_SET_IF([PY3_BIN],
         [AC_MSG_CHECKING([for $PY3_BIN major version number])
          AS_VAR_SET([ptpm_py3majorver],
                     ["`$PY3_BIN -c "import sys;\
                        print(sys.version_info.major)" PTPM_DUMP_ERR`"])
          AC_MSG_RESULT([$ptpm_py3majorver])])
   PTPM_VAR_EMPTY_IF([ptpm_py3majorver], [AS_VAR_SET([ptpm_py3majorver], [0])])

   AS_IF([PTPM_GREATER_OR_EQUAL_TEST([ptpm_py3majorver], [3]) &&\
          PTPM_VAR_SET_TEST([PY3_CFG])],
     [AC_MSG_CHECKING([for python3 version])
      AS_VAR_SET([PY3_VER],
                 ["`$PY3_BIN -c "import sys;print('%d.%d' %\
                    (sys.version_info.major, sys.version_info.minor))"\
                    PTPM_DUMP_ERR`"])
      PTPM_MSG_RESULT([PY3_VER])
      AS_VAR_SET([ptpm_py3verkey], ["python$PY3_VER"])

      AS_VAR_SET([ptpm_dirs],
                 ["`$PY3_BIN -c "import site;print('\n'.join(\
                    site.getsitepackages()))" PTPM_DUMP_ERR`"])
      PTPM_CROSS([ptpm_dirs])
      AC_MSG_CHECKING([for python3 site folder])
      PTPM_FOR([d], [$ptpm_dirs],
        [AS_IF([PTPM_GREP_TEST([d], ["^$ptpm_libdir"]) &&\
                PTPM_GREP_TEST([d], [$ptpm_py3verkey])],
               [AS_VAR_COPY([PY3_SITE], [d])
                PTPM_FOR_BREAK])])
      PTPM_VAR_EMPTY_IF([PY3_SITE],
            [PTPM_FOR([d], [$ptpm_dirs],
               [AS_IF([PTPM_NOT_GREP_TEST([d], ['/local/']) &&\
                       PTPM_GREP_TEST([d], [$ptpm_py3verkey])],
                      [AS_VAR_COPY([PY3_SITE], [d])
                       PTPM_FOR_BREAK])])])
      PTPM_VAR_EMPTY_IF([PY3_SITE],
            [PTPM_FOR([d], [$ptpm_dirs],
               [AS_IF([PTPM_GREP_TEST([d], ["^$ptpm_libdir"])],
                      [AS_VAR_COPY([PY3_SITE], [d])
                       PTPM_FOR_BREAK])])])
      PTPM_MSG_RESULT([PY3_SITE])

      AC_MSG_CHECKING([for python3 header files])
      PTPM_LIB_PKG_CONFIG([PY3], [python3])
      AS_VAR_SET([PY3_INC_FLAGS],
                 ["`$PY3_CFG --includes PTPM_DUMP_ERR`"])
      PTPM_CROSS([PY3_INC_FLAGS])
      PTPM_MSG_RESULT([PY3_INC_FLAGS])

      AC_MSG_CHECKING([for python3 linking])
      AS_VAR_SET([PY3_LIB_FLAGS], ["`$PY3_CFG --libs PTPM_DUMP_ERR`"])
      PTPM_CROSS([PY3_LIB_FLAGS])
      PTPM_MSG_RESULT([PY3_LIB_FLAGS])

      AC_MSG_CHECKING([for python3 extension suffix])
      AS_VAR_SET([PY3_EXT], ["`$PY3_CFG --extension-suffix PTPM_DUMP_ERR`"])
      PTPM_CROSS([PY3_EXT])
      PTPM_MSG_RESULT([PY3_EXT])])])

AC_SUBST([PY3_BIN])
AC_SUBST([PY3_CFG])
AC_SUBST([PY3_VER])
AC_SUBST([PY3_SITE])
AC_SUBST([PY3_INC_FLAGS])
AC_SUBST([PY3_LIB_FLAGS])
AC_SUBST([PY3_EXT])

#----------------------------------------------------------------
# Perl5

dnl Configured parameters
AS_VAR_COPY([ptpm_perlbin], [ptpm_alllang_default])
dnl Probed parameters
AS_UNSET([PERL])
AS_UNSET([PERL5_VER])
AS_UNSET([PERL5_SITE])
AS_UNSET([PERL5_INC_FLAGS])
AS_UNSET([PERL5_HAVE_TEST])
AS_UNSET([PERL5_HAVE_TOUCH])

AC_ARG_WITH([perl5],
            [AS_HELP_STRING([--without-perl5], [Disable Perl5])]
            [AS_HELP_STRING([--with-perl5=path],
                            [Set location of Perl5 executable])],
            [AS_VAR_COPY([ptpm_perlbin], [withval])])

AS_VAR_IF([ptpm_perlbin], ['no'],
  [AC_MSG_NOTICE([Disabling Perl5])],
  [AS_VAR_IF([ptpm_perlbin], ['yes'],
         [AC_CHECK_TOOLS([PERL], [perl perl5])],
         [AS_VAR_COPY([PERL], [ptpm_perlbin])])
   AC_MSG_CHECKING([for Perl5 confiuration])
   PTPM_VAR_SET_IF([PERL],
     [AS_VAR_SET([PERL5_VER],
                 ["`$PERL -e 'print "$^V"' | $SED 's%^v%%' PTPM_DUMP_ERR`"])
      AS_VAR_SET([ptpm_perl_dir],
                 ["`$PERL -MConfig -le 'print $Config{archlibexp}'\
                    PTPM_DUMP_ERR`"])
      AS_IF([PTPM_SYMBOLIC_LINK_TEST(["$ptpm_perl_dir"]) &&\
             PTPM_VAR_SET_TEST([READLINK])],
            [AS_VAR_SET([PERL5_SITE],
                        ["`$READLINK -f $ptpm_perl_dir PTPM_DUMP_ERR`"])
             PTPM_VAR_EMPTY_IF([PERL5_SITE],
                   [AS_VAR_SET([PERL5_SITE], ["$ptpm_perl_dir"])])],
            [AS_VAR_SET([PERL5_SITE], ["$ptpm_perl_dir"])])
      PTPM_CROSS([PERL5_SITE])
      PTPM_MSG_RESULT([PERL5_SITE])

      AC_MSG_CHECKING([for Perl5 compilation flags])
      AS_IF([$PERL -e 'use ExtUtils::Embed' PTPM_DUMP_ALL],
            [PTPM_FOR([d], [`$PERL -MExtUtils::Embed -e ccopts PTPM_DUMP_ERR`],
                      [AS_CASE([$d],
                               [-D*],
                               [AS_VAR_APPEND([PERL5_INC_FLAGS], [" $d"])],
                               [-I*],
                               [AS_VAR_APPEND([PERL5_INC_FLAGS], [" $d"])])])])
      AS_IF([PTPM_VAR_EMPTY_TEST([PERL5_INC_FLAGS]) &&\
             PTPM_VAR_SET_TEST([PERL5_SITE])],
            [PTPM_FOR([d], ["$PERL5_SITE" "$PERL5_SITE/CORE"],
               [PTPM_FILE_IF(["$d/perl.h"],
                      [AS_VAR_SET([PERL5_INC_FLAGS],
                                  ["-I$d"])
                       PTPM_FOR_BREAK])])])
      PTPM_CROSS([PERL5_INC_FLAGS])
      PTPM_MSG_RESULT([PERL5_INC_FLAGS])

      AS_IF([$PERL -e 'use Test::Class;Test::More' PTPM_DUMP_ALL],
            [AS_VAR_SET([PERL5_HAVE_TEST], [1])])
      AS_IF([$PERL -e 'use File::Touch' PTPM_DUMP_ALL],
            [AS_VAR_SET([PERL5_HAVE_TOUCH], [1])])],
     [AC_MSG_RESULT([not available])])])

AC_SUBST([PERL])
AC_SUBST([PERL5_VER])
AC_SUBST([PERL5_SITE])
AC_SUBST([PERL5_INC_FLAGS])
AC_SUBST([PERL5_HAVE_TEST])
AC_SUBST([PERL5_HAVE_TOUCH])

#----------------------------------------------------------------
# Ruby

dnl Configured parameters
AS_VAR_COPY([ptpm_rubybin], [ptpm_alllang_default])
dnl Probed parameters
AS_UNSET([RUBY])
AS_UNSET([RUBY_VER])
AS_UNSET([RUBY_SITE])
AS_UNSET([RUBY_INC_FLAGS])
AS_UNSET([RUBY_LIB_FLAGS])

AC_ARG_WITH([ruby],
            [AS_HELP_STRING([--without-ruby], [Disable Ruby])]
            [AS_HELP_STRING([--with-ruby=path],
                            [Set location of Ruby executable])],
            [AS_VAR_COPY([ptpm_rubybin], [withval])])

dnl configuration comes from rbconfig.rb
AS_VAR_IF([ptpm_rubybin], ['no'],
  [AC_MSG_NOTICE([Disabling Ruby])],
  [AS_VAR_IF([ptpm_rubybin], ['yes'],
         [AC_CHECK_TOOL([RUBY], [ruby])],
         [AS_VAR_COPY([RUBY], [ptpm_rubybin])])
   AC_MSG_CHECKING([for Ruby version])
   PTPM_VAR_SET_IF([RUBY],
     [AS_VAR_SET([RUBY_VER],
                 ["`$RUBY -e 'v=RUBY_VERSION;print v' PTPM_DUMP_ERR`"])
      PTPM_MSG_RESULT([RUBY_VER])
      AS_VAR_SET([ptpm_ruby_mver],
                 ["`$RUBY -e 'v=RUBY_VERSION.match %r%^(\d+\.\d+)%'\
                          -e 'print v[[1]]' PTPM_DUMP_ERR`"])
      AC_MSG_CHECKING([for Ruby site])
      PTPM_VAR_PKG_CONFIG([RUBY_SITE], [vendorarchdir], [ruby-$ptpm_ruby_mver])
      PTPM_VAR_EMPTY_IF([RUBY_SITE],
                [PTPM_VAR_PKG_CONFIG([RUBY_SITE], [vendorarchdir], [ruby])])
      PTPM_VAR_EMPTY_IF([RUBY_SITE],
                [AS_VAR_SET([RUBY_SITE],
                            ["`$RUBY -rrbconfig -e\
                              'print RbConfig::CONFIG[["vendorarchdir"]]'\
                               PTPM_DUMP_ERR`"])])
      PTPM_CROSS([RUBY_SITE])
      PTPM_MSG_RESULT([RUBY_SITE])

      dnl try using pkg-config,
      PTPM_LIB_PKG_CONFIG([RUBY], [ruby-$ptpm_ruby_mver])
      AS_IF([PTPM_VAR_EMPTY_TEST([RUBY_INC_FLAGS]) &&\
             PTPM_VAR_EMPTY_TEST([RUBY_LIB_FLAGS])],
            [PTPM_LIB_PKG_CONFIG([RUBY], [ruby])])

      dnl If we do not have pkg config, fall back
      AS_IF([PTPM_VAR_EMPTY_TEST([RUBY_INC_FLAGS]) &&\
             PTPM_VAR_EMPTY_TEST([RUBY_LIB_FLAGS])],
            [AS_VAR_SET([ptpm_rubyhdrdir],
                        ["`$RUBY -rrbconfig -e\
                          'print RbConfig::CONFIG[["rubyhdrdir"]]'\
                          PTPM_DUMP_ERR`"])
             AS_IF([PTPM_VAR_SET_TEST([ptpm_rubyhdrdir]) &&\
                    PTPM_FILE_TEST(["$ptpm_rubyhdrdir/ruby.h"])],
                   [AS_VAR_SET([RUBY_INC_FLAGS],
                               ["-I$ptpm_rubyhdrdir"])])
             AS_VAR_SET([ptpm_rubyarchhdrdir],
                        ["`$RUBY -rrbconfig -e\
                          'print RbConfig::CONFIG[["rubyarchhdrdir"]]'\
                           PTPM_DUMP_ERR`"])
             PTPM_CROSS([ptpm_rubyarchhdrdir])
             AS_IF([PTPM_VAR_SET_TEST([ptpm_rubyarchhdrdir]) &&\
                    PTPM_VAR_SET_TEST([RUBY_INC_FLAGS])],
                   [AS_VAR_SET([RUBY_INC_FLAGS],
                               ["-I$ptpm_rubyarchhdrdir $RUBY_INC_FLAGS"])])
             dnl Set Library flags
             AS_VAR_SET([RUBY_LIB_FLAGS],
                        ["`$RUBY -rrbconfig -e\
                          'print RbConfig::CONFIG[["LIBRUBYARG_SHARED"]]'\
                           PTPM_DUMP_ERR`"])
             AS_VAR_APPEND([RUBY_LIB_FLAGS],
                        [" `$RUBY -rrbconfig -e\
                           'print RbConfig::CONFIG[["LIBS"]]' PTPM_DUMP_ERR`"])])
      PTPM_CROSS([RUBY_INC_FLAGS])
      PTPM_CROSS([RUBY_LIB_FLAGS])
      AS_VAR_APPEND([CPPFLAGS], [" $RUBY_INC_FLAGS"])
      AC_COMPILE_IFELSE([AC_LANG_PROGRAM([$ptpm_c_include <ruby.h>])], [],
                        [AS_UNSET([RUBY_INC_FLAGS])
                         AS_UNSET([RUBY_LIB_FLAGS])])
      AS_VAR_COPY([CPPFLAGS], [ptpm_keep_cppflags])
      AC_MSG_CHECKING([for Ruby header files])
      PTPM_MSG_RESULT([RUBY_INC_FLAGS])
      AC_MSG_CHECKING([for Ruby link flags])
      PTPM_MSG_RESULT([RUBY_LIB_FLAGS])],
     [AC_MSG_RESULT([ruby is not installed])])])

AC_SUBST([RUBY])
AC_SUBST([RUBY_VER])
AC_SUBST([RUBY_SITE])
AC_SUBST([RUBY_INC_FLAGS])
AC_SUBST([RUBY_LIB_FLAGS])

#----------------------------------------------------------------
# PHP

dnl Configured parameters
AS_VAR_COPY([ptpm_phpbin], [ptpm_alllang_default])
dnl Probed parameters
AS_UNSET([ptpm_phpdir])
AS_UNSET([PHP])
AS_UNSET([PHP_CFG])
AS_UNSET([PHP_VER])
AS_UNSET([PHP_SITE])
AS_UNSET([PHP_INCDIR])
AS_UNSET([PHP_INC_FLAGS])
AS_UNSET([PHP_UNIT])

AC_ARG_WITH([php],
            [AS_HELP_STRING([--without-php], [Disable PHP])]
            [AS_HELP_STRING([--with-php=path], [Set location of PHP executable])],
            [AS_VAR_COPY([ptpm_phpbin], [withval])])

AS_VAR_IF([ptpm_phpbin], ['no'],
  [AC_MSG_NOTICE([Disabling PHP])],
  [AS_VAR_IF([ptpm_phpbin], ['yes'],
         [AS_UNSET([ptpm_php_vers])
          PTPM_LOOP_RANGE([d], [4], [-1], [0],
                          [AS_VAR_APPEND([ptpm_php_vers], [" php8.$d"])])
          AS_VAR_APPEND([ptpm_php_vers],
                        [" php7.4 php7.3 php7.2 php7.1 php7.0 php"])
          AC_CHECK_TOOLS([PHP], [$ptpm_php_vers])],
         [AS_VAR_COPY([PHP], [ptpm_phpbin])])
   PTPM_VAR_SET_IF([PHP],
     [AS_CASE([$PHP],
              [php7.*|php8.*],
              [PTPM_VAR_SED_COPY([ptpm_php_cfgver], [PHP],
                                 ['s%[[78]]\..*$%-config&%'])],
              [AS_VAR_SET([ptpm_php_cfgver], ["$PHP-config"])])

      AC_MSG_CHECKING([for PHP include folder])
      AS_VAR_SET([ptpm_dirs],
                 ["`$PHP -r 'print get_include_path();' | $SED 's%:% %g'\
                    PTPM_DUMP_ERR`"])
      PTPM_FOR([d], [$ptpm_dirs],
        [PTPM_VAR_ELSE_IF([d], ['.'],
               [AS_VAR_COPY([ptpm_phpdir], [d])
                PTPM_FOR_BREAK])])
      PTPM_MSG_RESULT([ptpm_phpdir])

      AC_CHECK_TOOLS([PHP_CFG], [$ptpm_php_cfgver php-config])
      PTPM_VAR_SET_IF([PHP_CFG],
        [AC_MSG_CHECKING([for PHP version])
         AS_VAR_SET([PHP_VER], ["`$PHP_CFG --version PTPM_DUMP_ERR`"])
         PTPM_MSG_RESULT([PHP_VER])

         AC_MSG_CHECKING([for PHP extensions])
         AS_VAR_SET([PHP_SITE], ["`$PHP_CFG --extension-dir PTPM_DUMP_ERR`"])
         PTPM_MSG_RESULT([PHP_SITE])

         AC_MSG_CHECKING([for PHP headers base folder])
         AS_VAR_SET([PHP_INCDIR], ["`$PHP_CFG --include-dir PTPM_DUMP_ERR`"])
         PTPM_MSG_RESULT([PHP_INCDIR])

         AC_MSG_CHECKING([for PHP header files])
         AS_CASE([$PHP_VER],
                 [7.*|8.*],
                 [AS_VAR_SET([ptpm_phpinc_flags],
                             ["`$PHP_CFG --includes PTPM_DUMP_ERR`"])
                  AS_VAR_SET([ptpm_sub], ['${PHP_INCDIR}'])
                  PTPM_VAR_SET_IF([ptpm_phpinc_flags],
                        [PTPM_VAR_SED_COPY([PHP_INC_FLAGS], [ptpm_phpinc_flags],
                                           ["s%$PHP_INCDIR%$ptpm_sub%g"])])
                  PTPM_MSG_RESULT([PHP_INC_FLAGS])],
                 [''],
                 [AS_VAR_SET([msg], ["could not find $PHP_CFG or obtain"])
                  AC_MSG_RESULT([$msg PHP version from it])],
                 [AC_MSG_RESULT([found PHP $PHP_VER - not PHP 7 or 8])])])

      PTPM_LOOP_RANGE([d], [15], [-1], [2],
                      [AS_VAR_APPEND([ptpm_phpunit], [" phpunit$d"])])
      AC_CHECK_TOOLS([PHP_UNIT], [$ptpm_phpunit phpunit])])])

AC_SUBST([PHP])
AC_SUBST([PHP_CFG])
AC_SUBST([PHP_VER])
AC_SUBST([PHP_SITE])
AC_SUBST([PHP_INCDIR])
AC_SUBST([PHP_INC_FLAGS])
AC_SUBST([PHP_UNIT])

#----------------------------------------------------------------
# Lua

dnl Configured parameters
AS_VAR_COPY([ptpm_luabin], [ptpm_alllang_default])
AS_UNSET([ptpm_luainclude])
AS_UNSET([ptpm_lualib])
dnl Probed parameters
AS_UNSET([LUA_BIN])
AS_UNSET([LUA_VER])
AS_UNSET([LUA_INC_FLAGS])
AS_UNSET([LUA_LIB_FLAGS])
AS_UNSET([LUA_UNIT])
AS_UNSET([LUA_VERS])
AS_UNSET([LUA_5_1_INC_FLAGS])
AS_UNSET([LUA_5_2_INC_FLAGS])
AS_UNSET([LUA_5_3_INC_FLAGS])
AS_UNSET([LUA_5_4_INC_FLAGS])
AS_UNSET([LUA_5_5_INC_FLAGS])
AS_UNSET([LUA_5_1_LIB_FLAGS])
AS_UNSET([LUA_5_2_LIB_FLAGS])
AS_UNSET([LUA_5_3_LIB_FLAGS])
AS_UNSET([LUA_5_4_LIB_FLAGS])
AS_UNSET([LUA_5_5_LIB_FLAGS])
AS_UNSET([LUA_UNIT_VERS])

AC_ARG_WITH([lua],
            [AS_HELP_STRING([--without-lua], [Disable Lua])]
            [AS_HELP_STRING([--with-lua=path],
                            [Set location of Lua executable])],
            [AS_VAR_COPY([ptpm_luabin], [withval])])
AC_ARG_WITH([luaincl],
            [AS_HELP_STRING([--with-luaincl=path],
                            [Set location of Lua include directory])],
            [AS_VAR_COPY([ptpm_luainclude], [withval])])
AC_ARG_WITH([lualib],
            [AS_HELP_STRING([--with-lualib=path],
                            [Set location of Lua library directory])],
            [AS_VAR_COPY([ptpm_lualib], [withval])])

AS_VAR_IF([ptpm_luabin], ['no'],
  [AC_MSG_NOTICE([Disabling Lua])],
  [AS_VAR_IF([ptpm_luabin], ['yes'],
     [AS_UNSET([ptpm_lua_vers])
      PTPM_LOOP_RANGE([d], [5], [-1], [1],
                      [AS_VAR_APPEND([ptpm_lua_vers], [" lua5.$d"])])
      AC_CHECK_TOOLS([LUA_BIN], [$ptpm_lua_vers lua])],
     [AS_IF([$ptpm_luabin -v | $GREP -i Lua PTPM_DUMP_ALL],
            [AS_VAR_COPY([LUA_BIN], [ptpm_luabin])],
            [AC_MSG_ERROR([$ptpm_luabin lua tool is unavailable])])])

   dnl Try to probe all Lua versions
   dnl Some systems like Debian have several
   AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_luainclude]) &&\
          PTPM_VAR_EMPTY_TEST([ptpm_lualib])],
         [dnl First try package config
          PTPM_LOOP_RANGE([d], [1], [1], [5],
               [AS_UNSET([ptpm_tmp_INC_FLAGS])
                AS_UNSET([ptpm_tmp_LIB_FLAGS])
                PTPM_LIB_PKG_CONFIG([ptpm_tmp], [lua5.$d])
                AS_IF([PTPM_VAR_SET_TEST([ptpm_tmp_INC_FLAGS]) ||\
                       PTPM_VAR_SET_TEST([ptpm_tmp_LIB_FLAGS])],
                      [AS_VAR_APPEND([LUA_VERS], [" 5.$d"])
                       AS_VAR_COPY([LUA_5_${d}_INC_FLAGS],
                                   [ptpm_tmp_INC_FLAGS])
                       AS_VAR_COPY([LUA_5_${d}_LIB_FLAGS],
                                   [ptpm_tmp_LIB_FLAGS])])])
          dnl Search for headers, in case we do not have a package config
          PTPM_FOR([d], [$ptpm_include_dirs],
            [PTPM_FOR([i], [$d/lua5.*],
               [PTPM_FILE_IF(["$i/lua.h"],
                  [PTPM_VAR_SED_COPY([n], [i], ["s%$d/lua%%"])
                   AS_IF([PTPM_NOT_IN_LIST_TEST([n], [LUA_VERS])],
                                  [PTPM_VAR_SED_COPY([j], [n], ['s%\.%_%'])
                                   AS_VAR_SET([LUA_${j}_INC_FLAGS], ["-I$i"])
                                   AS_VAR_SET([LUA_${j}_LIB_FLAGS], ["-llua$n"])
                                   AS_VAR_APPEND([LUA_VERS], [" $n"])])])])])
          dnl Find luaunit for all lua found
          PTPM_FOR([d], [$LUA_VERS],
                   [AS_IF([lua$d -e "require 'luaunit'" PTPM_DUMP_ALL],
                          [AS_VAR_APPEND([LUA_UNIT_VERS], [" $d"])])])])

   PTPM_VAR_SET_IF([LUA_BIN],
     [AS_VAR_SET([lua_version],
                 ["`$LUA_BIN -e 'print(string.match(_VERSION, "%d+[.]%d+"))'\
                     PTPM_DUMP_ERR`"])
      PTPM_VAR_SET_IF([LUA_VERS],
        [AS_IF([PTPM_NOT_IN_LIST_TEST([lua_version], [LUA_VERS])],
               [PTPM_VAR_SED_COPY([j], [lua_version], ['s%\.%_%'])
                AS_UNSET([ptpm_tmp_INC_FLAGS])
                AS_UNSET([ptpm_tmp_LIB_FLAGS])
                AS_UNSET([ptpm_lua_found])
                PTPM_LIB_PKG_CONFIG([ptpm_tmp], [lua])
                dnl Search for headers, in case we do not have a package config
                AS_IF([PTPM_VAR_SET_TEST([ptpm_tmp_INC_FLAGS]) ||\
                       PTPM_VAR_SET_TEST([ptpm_tmp_LIB_FLAGS])],
                      [AS_VAR_COPY([LUA_${j}_INC_FLAGS],
                                   [ptpm_tmp_INC_FLAGS])
                       AS_VAR_COPY([LUA_${j}_LIB_FLAGS],
                                   [ptpm_tmp_LIB_FLAGS])
                       AS_VAR_APPEND([LUA_VERS], [" $lua_version"])
                       AS_VAR_SET([ptpm_lua_found], [1])],
                      dnl Search for headers
                      dnl  in case we do not have a package config
                      [PTPM_FOR([d], [$ptpm_include_dirs],
                                [PTPM_FILE_IF(["$d/lua.h"],
                                   [AS_VAR_SET([LUA_${j}_INC_FLAGS], ["-I$d"])
                                    AS_VAR_SET([LUA_${j}_LIB_FLAGS], ['-llua'])
                                    AS_VAR_APPEND([LUA_VERS], [" $lua_version"])
                                    AS_VAR_SET([ptpm_lua_found], [1])
                                    PTPM_FOR_BREAK])])])
                AS_IF([PTPM_VAR_SET_TEST([ptpm_lua_found]) &&\
                       $LUA_BIN -e "require 'luaunit'" PTPM_DUMP_ALL],
                      [AS_VAR_APPEND([LUA_UNIT_VERS], [" $lua_version"])])])],
        [AC_MSG_CHECKING([Lua version])
         AS_VAR_SET([LUA_VER], ["$lua_version"])
         PTPM_MSG_RESULT([LUA_VER])

         AS_CASE([$LUA_VER],
                 [5.*], [],
                 [AS_VAR_SET([msg], ['Unsupport Lua version'])
                  AC_MSG_WARN([$msg this version of Lua])
                  AS_UNSET([LUA_BIN])])

         dnl Set Cflags
         PTPM_VAR_SET_IF([LUA_BIN],
            [PTPM_LIB_PKG_CONFIG([LUA], [lua])
             AC_MSG_CHECKING([for lua.h location])
             PTPM_VAR_SET_IF([ptpm_luainclude],
                [AC_CHECK_FILE([$ptpm_luainclude/lua.h],
                   [AS_VAR_SET([LUA_INC_FLAGS], ["-I$ptpm_luainclude"])
                    AC_MSG_RESULT([$ptpm_luainclude/lua.h])],
                   [AS_UNSET([LUA_BIN])
                    AC_MSG_RESULT([configured 'luaincl' path does not exist])])],
                [PTPM_VAR_EMPTY_IF([LUA_INC_FLAGS],
                   [AC_MSG_RESULT([Search header on system])
                    AC_CHECK_HEADER([lua.h],
                      [AC_MSG_NOTICE([Header on system])],
                      dnl Some systems like Debian
                      dnl  use /usr/include/lua5.n/lua.h
                      [AC_MSG_CHECKING([Search lua.h on all folsers])
                       AS_UNSET([ptpm_dirs])
                       PTPM_FOR([d], [$ptpm_include_dirs],
                         [AS_VAR_APPEND([ptpm_dirs],
                                        [" $d $d/lua$LUA_VER"])])
                       PTPM_FOR([d], [$ptpm_dirs],
                         [PTPM_FILE_IF(["$d/lua.h"],
                                [AC_MSG_RESULT([$d/lua.h])
                                 AS_VAR_SET([LUA_INC_FLAGS],
                                            ["-I$d"])
                                 PTPM_FOR_BREAK])])
                       PTPM_VAR_EMPTY_IF([LUA_INC_FLAGS],
                             [AC_MSG_RESULT([not found])
                              AS_UNSET([LUA_BIN])])])])])])

         dnl Set libs flags
         PTPM_VAR_SET_IF([LUA_BIN],
           [PTPM_VAR_SET_IF([ptpm_lualib],
                  [AC_CHECK_FILE([$ptpm_lualib/liblua.so],
                                 [AS_VAR_SET([LUA_LIB_FLAGS], ["-L$ptpm_lualib -llua"])],
                                 [AS_UNSET([LUA_BIN])])],
                  [PTPM_VAR_EMPTY_IF([LUA_LIB_FLAGS],
                             [AC_SEARCH_LIBS([lua_close],
                                             [lua lua$LUA_VER],
                                             [AS_VAR_SET([LUA_LIB_FLAGS], ["-l$ac_lib"])],
                                             [AS_UNSET([LUA_BIN])])])])])

         PTPM_VAR_SET_IF([LUA_BIN],
                         dnl Check if we have Lua unit test
                         [AS_IF([$LUA_BIN -e "require 'luaunit'"\
                                 PTPM_DUMP_ALL],
                                [AS_VAR_SET([LUA_UNIT], [1])])],
                         dnl Clear flags on any error
                         [AS_UNSET([LUA_INC_FLAGS])
                          AS_UNSET([LUA_LIB_FLAGS])])])])])

AC_SUBST([LUA_BIN])
AC_SUBST([LUA_VER])
AC_SUBST([LUA_INC_FLAGS])
AC_SUBST([LUA_LIB_FLAGS])
AC_SUBST([LUA_UNIT])
AC_SUBST([LUA_VERS])
AC_SUBST([LUA_5_1_INC_FLAGS])
AC_SUBST([LUA_5_2_INC_FLAGS])
AC_SUBST([LUA_5_3_INC_FLAGS])
AC_SUBST([LUA_5_4_INC_FLAGS])
AC_SUBST([LUA_5_5_INC_FLAGS])
AC_SUBST([LUA_5_1_LIB_FLAGS])
AC_SUBST([LUA_5_2_LIB_FLAGS])
AC_SUBST([LUA_5_3_LIB_FLAGS])
AC_SUBST([LUA_5_4_LIB_FLAGS])
AC_SUBST([LUA_5_5_LIB_FLAGS])
AC_SUBST([LUA_UNIT_VERS])

#----------------------------------------------------------------
# golang

dnl Configured parameters
AS_VAR_COPY([ptpm_go], [ptpm_alllang_default])
dnl Probed parameters
AS_UNSET([ptpm_gover])
AS_UNSET([GO_BIN])
AS_UNSET([GO_MINVER])
AS_UNSET([GOROOT])
AS_UNSET([GOARCH])

AC_ARG_WITH([go],
            [AS_HELP_STRING([--without-go], [Disable Go])]
            [AS_HELP_STRING([--with-go=path],
                            [Set location of Go executable])],
            [AS_VAR_COPY([ptpm_go], [withval])])

AS_VAR_IF([ptpm_go], ['no'],
  [AC_MSG_NOTICE([Disabling Go])],
  [AS_VAR_IF([ptpm_go], ['yes'],
         [AC_CHECK_TOOL([GO_BIN], [go])],
         [AS_VAR_COPY([GO_BIN], [ptpm_go])])
   PTPM_VAR_SET_IF([GO_BIN],
     [AS_VAR_SET([GOROOT],
                 ["`$GO_BIN env GOROOT`"])
      AS_VAR_SET([ptpm_gover],
                 ["`$GO_BIN version |\
                    $SED 's%^go version go%%;s% .*%%' PTPM_DUMP_ERR`"])
      AS_VERSION_COMPARE([1.18], [$ptpm_gover],
                         [AS_VAR_COPY([GO_MINVER], [ptpm_gover])], dnl above 1.18
                         [AS_VAR_COPY([GO_MINVER], [ptpm_gover])]) dnl equal 1.18

      PTPM_VAR_SET_IF([USE_CROSS_COMPILE],
            [AS_VAR_SET([GOARCH], ["`./tools/goarch.sh "$host_cpu"`"])])])])

AC_SUBST([GO_BIN])
AC_SUBST([GO_MINVER])
AC_SUBST([GOROOT])
AC_SUBST([GOARCH])

#----------------------------------------------------------------
# Java

dnl Configured parameters
AS_VAR_COPY([ptpm_javabin], [ptpm_alllang_default])
AS_UNSET([ptpm_javacbin])
AS_UNSET([ptpm_javaincdir])
AS_UNSET([ptpm_javajar])
dnl Probed parameters
AS_UNSET([JAR])
AS_UNSET([JAVA])
AS_UNSET([JAVAC])
AS_UNSET([JAVAINC])
AS_UNSET([JAVAFLAGS])
AS_UNSET([JAVA_MINVER])
AS_UNSET([JAVA_JAR_DIR])
AS_UNSET([JAVA_JNI_DIR])
AS_UNSET([JAVA_JUNIT])
AS_UNSET([JAVA_JUNIT_OPT])
AS_UNSET([JAVA_JUNIT_API])
AS_UNSET([JAVA_JUNIT_CONSOLE])
AS_UNSET([JAVA_VERSION_MAJOR])

AC_ARG_WITH([java],
            [AS_HELP_STRING([--without-java], [Disable Java])]
            [AS_HELP_STRING([--with-java=path],
                            [Set location of java executable])],
            [AS_VAR_COPY([ptpm_javabin], [withval])])
AC_ARG_WITH([javac],
            [AS_HELP_STRING([--with-javac=path],
                            [Set location of javac executablea])],
            [AS_VAR_COPY([ptpm_javacbin], [withval])])
AC_ARG_WITH([javaincl],
            [AS_HELP_STRING([--with-javaincl=path],
                            [Set location of Java include directory])],
            [AS_VAR_COPY([ptpm_javaincdir], [withval])])
AC_ARG_WITH([javajar],
            [AS_HELP_STRING([--with-javajar=path],
                            [Set location of Java JARs directory])],
            [AS_VAR_COPY([ptpm_javajar], [withval])])

AS_VAR_IF([ptpm_javabin], [no], [AC_MSG_NOTICE([Disabling Java])],

  dnl Detect everything we need for Java: java for running Java tests, javac for
  dnl compiling them and C headers for compiling C code.

  dnl If JAVA_HOME is defined and contains everything needed, as it's supposed to,
  dnl just use it. Otherwise try to locate the necessary files in the path.

  [AC_MSG_CHECKING([for java JDK])
   AS_VAR_SET([ptpm_java_conftest],
              [['class c{public static void main(String a[]){']])
   AS_VAR_SET([ptpm_java_getprop], ['System.out.print(System.getProperty("'])
   AS_VAR_SET([ptpm_java_conftest_ed], ['"));}}'])
   PTPM_VAR_SET_IF([JAVA_HOME],
     dnl Don't complain about missing executables/headers if they had been
     dnl explicitly overridden from the command line, but otherwise verify that we
     dnl have everything we need.
     [AS_VAR_SET([ptpm_java_home_ok], [1])
      AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_javabin]) && PTPM_NOT_EXR_TEST(["$JAVA_HOME/bin/java"])],
            [AC_MSG_WARN([No java executable under JAVA_HOME.])
             AS_VAR_SET([ptpm_java_home_ok], [0])])
      AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_javacbin]) && PTPM_NOT_EXR_TEST(["$JAVA_HOME/bin/javac"])],
            [AC_MSG_WARN([No javac executable under JAVA_HOME.])
             AS_VAR_SET([ptpm_java_home_ok], [0])])

      dnl By default the headers are under JAVA_HOME/include
      PTPM_VAR_EMPTY_IF([JAVA_HOME_INCDIR],
                        [AS_VAR_SET([JAVA_HOME_INCDIR], ["$JAVA_HOME/include"])])
      AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_javaincdir]) &&\
             PTPM_NOT_FILE_TEST(["$JAVA_HOME_INCDIR/jni.h"])],
            [AC_MSG_WARN([No java headers under JAVA_HOME (does it point to a JDK and not just JRE?).])
             AS_VAR_SET([ptpm_java_home_ok], [0])])
      AS_VAR_IF([ptpm_java_home_ok], [1],
                [AC_MSG_RESULT([found (in $JAVA_HOME)])],
                [AC_MSG_RESULT([no])
                 AC_MSG_WARN([JAVA_HOME ($JAVA_HOME) is defined but does not point to a complete JDK installation, ignoring it.])
                 AS_UNSET([JAVA_HOME])])],
     [AC_MSG_RESULT([no (JAVA_HOME is not defined)])])

   AS_VAR_IF([ptpm_javabin], [yes],
             [PTPM_VAR_SET_IF([JAVA_HOME],
                              [AS_VAR_SET([JAVA], ["$JAVA_HOME/bin/java"])],
                              [AC_CHECK_TOOLS([JAVA], [java kaffe guavac])])],
             [AS_VAR_COPY([JAVA], [ptpm_javabin])])

   PTPM_VAR_EMPTY_IF([ptpm_javacbin],
      [PTPM_VAR_SET_IF([JAVA_HOME],
                       [AS_VAR_SET([JAVAC], ["$JAVA_HOME/bin/javac"])],
                       [AC_CHECK_TOOL([JAVAC], [javac])])],
      [AS_VAR_COPY([JAVAC], [ptpm_javacbin])])

   PTPM_VAR_SET_IF([JAVAC],
      [AC_MSG_CHECKING([java major version])
       AS_VAR_SET([ptpm_javac_version], [`"$JAVAC" -version 2>&1`])
       PTPM_VAR_SED_COPY([ptpm_java_version_num],
                         [ptpm_javac_version], [-n 's%^javac %%p'])
       AS_VAR_SET([JAVA_VERSION_MAJOR], [1])
       PTPM_VAR_SET_IF([ptpm_java_version_num],
                       dnl Until Java 8 version number was in format "1.x.y_z", starting from Java 9 it's "x.y.z".
                       [PTPM_VAR_SED_COPY([JAVA_VERSION_MAJOR],
                                          [ptpm_java_version_num],
                                          ['s%^1\.%%;s%\..*%%;s%-.*%%'])])
       AC_MSG_RESULT([$JAVA_VERSION_MAJOR])
       AS_IF([PTPM_GREATER_OR_EQUAL_TEST([JAVA_VERSION_MAJOR], [21])],
             [AS_VAR_COPY([JAVA_MINVER], [JAVA_VERSION_MAJOR])])
      ])

   AC_MSG_CHECKING([for java include file jni.h])

   PTPM_VAR_SET_IF([ptpm_javaincdir],
       [PTPM_FILE_IF(["$ptpm_javaincdir/jni.h"],
                     [AS_VAR_SET([JAVAINC], ["-I$ptpm_javaincdir"])])],
       [PTPM_VAR_SET_IF([JAVA_HOME],
            [AS_VAR_COPY([ptpm_javaincdir], [JAVA_HOME_INCDIR])
             AS_VAR_SET([JAVAINC], ["-I$JAVA_HOME_INCDIR"])],
            [AS_UNSET([ptpm_javaincdirs])
             PTPM_FOR([d], [j2sdk jdk],
                      [AS_VAR_APPEND([ptpm_javaincdirs],
                                     ["/usr/$d*/include /usr/local/$d*/include
                                       /opt/$d*/include /usr/java/$d*/include"])])
             PTPM_FOR([d], [java/include include/kaffe include/java],
                      [AS_VAR_APPEND([ptpm_javaincdirs],
                                     ["/usr/$d /usr/local/$d /opt/$d"])])
             AS_VAR_APPEND([ptpm_javaincdirs],
                           ["/usr/lib/java/include /usr/lib/jvm/java*/include
                             /usr/lib64/jvm/java*/include /usr/include
                             /usr/lib/openjdk*/include /usr/lib64/openjdk*/include
                             /opt/openjdk*/include"])
             dnl In case we have several Java versions
             PTPM_VAR_SET_IF([JAVA_VERSION_MAJOR],
                    [PTPM_FOR([d], [$ptpm_javaincdirs],
                              [AS_IF([PTPM_FILE_TEST(["$d/jni.h"]) &&\
                                      PTPM_GREP_TEST([d], ["$JAVA_VERSION_MAJOR"])],
                                     [AS_VAR_COPY([ptpm_javaincdir], [d])
                                      PTPM_FOR_BREAK])])])
             PTPM_VAR_EMPTY_IF([ptpm_javaincdir],
                    [PTPM_FOR([d], [$ptpm_javaincdirs],
                              [PTPM_FILE_IF(["$d/jni.h"],
                                            [AS_VAR_COPY([ptpm_javaincdir], [d])
                                             PTPM_FOR_BREAK])])])
             PTPM_VAR_SET_IF([ptpm_javaincdir],
                             [AS_VAR_SET([JAVAINC], ["-I$ptpm_javaincdir"])
                              AS_VAR_SET([ptpm_java_home_maybe],
                                         ["`AS_DIRNAME(["$ptpm_javaincdir"])`"])])])])

   PTPM_VAR_EMPTY_IF([JAVAINC],
         [AC_MSG_RESULT([not found])],
         [AC_MSG_RESULT([$JAVAINC])
          dnl now look for <arch>/jni_md.h
          AC_MSG_CHECKING([for java include file jni_md.h])
          AS_VAR_SET([ptpm_javamddir],
                     [`find "$ptpm_javaincdir" -follow -name jni_md.h -print | tail -1`])
          PTPM_VAR_EMPTY_IF([ptpm_javamddir],
                            [AC_MSG_RESULT([not found])],
                            [AS_VAR_SET([ptpm_javamddir],
                                        ["-I`AS_DIRNAME(["$ptpm_javamddir"])`"])
                             AC_MSG_RESULT([$ptpm_javamddir])
                             AS_VAR_APPEND([JAVAINC], [" $ptpm_javamddir"])])])

   dnl Auto-detecting JAVA_HOME is not so easy,
   dnl below will only work up to and including jdk8
   AS_IF([PTPM_VAR_EMPTY_TEST([JAVA_HOME]) && PTPM_VAR_SET_TEST([ptpm_java_home_maybe])],
         [AC_MSG_CHECKING([for java jdk from jni include paths])
          PTPM_FILE_IF(["$ptpm_java_home_maybe/lib/tools.jar"],
                       [AS_VAR_COPY([JAVA_HOME], [ptpm_java_home_maybe])
                        AC_MSG_RESULT([$JAVA_HOME])],
                       [AC_MSG_RESULT([not found])])])
   AC_CHECK_TOOL([JAR], [jar])

   PTPM_VAR_SET_IF([JAVA],
       [AC_MSG_CHECKING([for java library path])
        AS_ECHO_N(["$ptpm_java_conftest$ptpm_java_getprop"]) > conftest.java
        AS_ECHO_N(["java.library.path$ptpm_java_conftest_ed"]) >> conftest.java
        AS_VAR_SET([ptpm_java_library_path], [`$JAVA conftest.java`])
        PTPM_VAR_SPLIT_ABS_DIRS([ptpm_java_library_paths], [ptpm_java_library_path])
        PTPM_FOR([d], [$ptpm_java_library_paths],
              [AS_IF([PTPM_GREP_TEST([d], [$build_cpu])],
                     [AS_VAR_COPY([JAVA_JNI_DIR], [d])
                      PTPM_CROSS([JAVA_JNI_DIR])
                      PTPM_FOR_BREAK])])
        PTPM_VAR_EMPTY_IF([JAVA_JNI_DIR],
              [PTPM_FOR([d], [$ptpm_java_library_paths],
                     [AS_VAR_COPY([JAVA_JNI_DIR], [d])
                      PTPM_FOR_BREAK])])
        PTPM_VAR_SET_IF([JAVA_JNI_DIR],
              [AC_MSG_RESULT([$JAVA_JNI_DIR])],
              [AC_MSG_RESULT([not found])])
       ])
   AC_MSG_CHECKING([for java jar path])
   PTPM_VAR_SET_IF([ptpm_javajar],
        [AS_VAR_COPY([JAVA_JAR_DIR], [ptpm_javajar])],
        [PTPM_VAR_SET_IF([JAVA],
              [AS_ECHO_N(["$ptpm_java_conftest$ptpm_java_getprop"]) > conftest.java
               AS_ECHO_N(["java.class.path$ptpm_java_conftest_ed"]) >> conftest.java
               AS_VAR_SET([ptpm_java_class_path], [`$JAVA conftest.java`])
               PTPM_VAR_SPLIT_ABS_DIRS([ptpm_java_class_paths], [ptpm_java_class_path])
               PTPM_VAR_SET_IF([ptpm_java_class_paths],
                    [PTPM_FOR([d], [$ptpm_java_class_paths],
                           [AS_VAR_COPY([JAVA_JAR_DIR], [d])
                            PTPM_FOR_BREAK])])])
         dnl check CLASSPATH
         AS_IF([PTPM_VAR_EMPTY_TEST([JAVA_JAR_DIR]) &&\
                PTPM_VAR_SET_TEST([CLASSPATH])],
               [PTPM_VAR_SPLIT_ABS_DIRS([ptpm_java_class_paths], [CLASSPATH])
                PTPM_VAR_SET_IF([ptpm_java_class_paths],
                     [PTPM_FOR([d], [$ptpm_java_class_paths],
                            [AS_VAR_COPY([JAVA_JAR_DIR], [d])
                             PTPM_FOR_BREAK])])])
         dnl use default value
         PTPM_VAR_EMPTY_IF([JAVA_JAR_DIR],
                           [AS_VAR_SET([JAVA_JAR_DIR],
                                       ['/usr/share/java'])])])
   PTPM_VAR_SET_IF([JAVA_JAR_DIR],
         [AC_MSG_RESULT([$JAVA_JAR_DIR])],
         [AC_MSG_RESULT([not found])])
   AC_MSG_CHECKING([for java junit5 jupiter api])
   AS_VAR_SET([ptpm_junits_api],
                ["$JAVA_JAR_DIR/junit-jupiter-api.jar
                  $JAVA_JAR_DIR/junit5/junit-jupiter-api.jar
                  /usr/share/junit*5/junit-jupiter-api.jar
                  /usr/share/junit*5/lib/junit-jupiter-api.jar"])
   PTPM_FOR([d], [$ptpm_junits_api],
            [PTPM_FILE_IF(["$d"],
                          [AS_VAR_COPY([JAVA_JUNIT_API], [d])
                           PTPM_FOR_BREAK])])
   dnl Newer Junit 5 needs:
   dnl The Java annotation for documenting of the @API status
   AS_VAR_SET([ptpm_junits_api_more1],
              ["$JAVA_JAR_DIR/apiguardian/apiguardian-api.jar
                /usr/share/apiguardian-api/lib/apiguardian-api.jar"])
   PTPM_FOR([d], [$ptpm_junits_api_more1],
            [PTPM_FILE_IF(["$d"],
                          [AS_VAR_APPEND([JAVA_JUNIT_API], [":$d"])
                           PTPM_FOR_BREAK])])
   PTPM_VAR_SET_IF([JAVA_JUNIT_API],
         [AC_MSG_RESULT([$JAVA_JUNIT_API])],
         [AC_MSG_RESULT([not found])])
   AS_VAR_SET([ptpm_junits_console],
                ["$JAVA_JAR_DIR/junit-platform-console-standalone.jar"])
   PTPM_FOR([d], [$ptpm_junits_console],
            [PTPM_FILE_IF(["$d"],
                          [AS_VAR_COPY([JAVA_JUNIT_CONSOLE], [d])
                           PTPM_FOR_BREAK])])
   AC_CHECK_TOOL([JAVA_JUNIT], [junit-platform-console])
   dnl Allow using 'System.loadLibrary', which is marked restricted!
   dnl https://docs.oracle.com/en/java/javase/25/core/restricted-methods.html
   dnl https://bugs.openjdk.org/browse/JDK-8317242
   AS_IF([PTPM_VAR_SET_TEST([JAVA_VERSION_MAJOR]) &&\
          PTPM_GREATER_OR_EQUAL_TEST([JAVA_VERSION_MAJOR], [22])],
         [AS_VAR_SET([JAVAFLAGS], ['--enable-native-access=ALL-UNNAMED'])
          AS_VAR_SET([JAVA_JUNIT_OPT],
                     ["JDK_JAVA_OPTIONS+=\" $JAVAFLAGS\""])])
  ])

AC_SUBST([JAR])
AC_SUBST([JAVA])
AC_SUBST([JAVAC])
AC_SUBST([JAVAINC])
AC_SUBST([JAVAFLAGS])
AC_SUBST([JAVA_HOME])
AC_SUBST([JAVA_MINVER])
AC_SUBST([JAVA_JNI_DIR])
AC_SUBST([JAVA_JAR_DIR])
AC_SUBST([JAVA_JUNIT])
AC_SUBST([JAVA_JUNIT_OPT])
AC_SUBST([JAVA_JUNIT_API])
AC_SUBST([JAVA_JUNIT_CONSOLE])
AC_SUBST([JAVA_VERSION_MAJOR])

#----------------------------------------------------------------
# JavaScript

dnl Configured parameters
AS_VAR_COPY([ptpm_with_javascript], [ptpm_alllang_default])
AS_UNSET([ptpm_jscoreincdir])
AS_UNSET([ptpm_jscorelib])
AS_UNSET([ptpm_jsv8incdir])
AS_UNSET([ptpm_jsv8libdir])
AS_UNSET([ptpm_nodejs_major_ver])
dnl Probed parameters
AS_UNSET([ptpm_jsv8lib])
AS_UNSET([ptpm_nodenapi_dir])
AS_UNSET([JAVASCRIPT])
dnl Node.js tools
AS_UNSET([NODEJS])
AS_UNSET([NODEPM])
AS_UNSET([NODEJS_VER])
AS_UNSET([JS_NODE_DIR])
AS_UNSET([NODENAPI_SYS_MODULES])
dnl V8
AS_UNSET([JSV8INC])
AS_UNSET([JSV8LIB])
AS_UNSET([JSV8EN])
dnl napi
AS_UNSET([JSNAPIINC])
AS_UNSET([JSNAPIEN])
dnl JavaScriptCore
AS_UNSET([JSCINC])
AS_UNSET([JSCLIB])
AS_UNSET([JSCVER])
AS_UNSET([JSCEN])

AC_ARG_WITH([javascript],
            [AS_HELP_STRING([--without-javascript],
                            [Disable JavaScript])],
            [AS_VAR_COPY([ptpm_with_javascript], [withval])])
dnl JavaScriptCore (Webkit)
AC_ARG_WITH([jscoreinc],
            [AS_HELP_STRING([--with-jscoreinc=path],
                            [Set location of JavaScriptCore/Webkit include directory])],
            [AS_VAR_COPY([ptpm_jscoreincdir], [withval])])
AC_ARG_WITH([jscorelib],
            [AS_HELP_STRING([--with-jscorelib=path],
                            [Set location of the JavaScriptCore/Webkit library directory])],
            [AS_VAR_SET([ptpm_jscorelib], ["-L$withval"])])
dnl V8 settings
AC_ARG_WITH([jsv8inc],
            [AS_HELP_STRING([--with-jsv8inc=path],
                            [Set location of JavaScript v8 include directory])],
            [AS_VAR_COPY([ptpm_jsv8incdir], [withval])])
AC_ARG_WITH([jsv8lib],
            [AS_HELP_STRING([--with-jsv8lib=path],
                            [Set location of V8 JavaScript library directory])],
            [AS_VAR_COPY([ptpm_jsv8libdir], [withval])])

AS_VAR_IF([ptpm_with_javascript], [no],
    [AC_MSG_NOTICE([Disabling JavaScript])],
    [AS_VAR_SET([JAVASCRIPT], [1])
     #----------------------------------------------------------------
     # Look for Node.js
     AC_CHECK_TOOLS([NODEJS], [node nodejs])
     PTPM_VAR_SET_IF([NODEJS],
           [AS_VAR_SET([ptpm_nodejs_version], [`"$NODEJS" -v 2>&1`])
            PTPM_VAR_SED_COPY([NODEJS_VER],
                              [ptpm_nodejs_version],
                              [['s%v\([0-9]\+\.[0-9]\+\).*%\1%']])
            PTPM_VAR_SED_COPY([ptpm_nodejs_major_ver],
                              [NODEJS_VER],
                              [['s%\..*%%']])
            AC_CHECK_TOOL([NODEPM], [npm])
            AC_MSG_CHECKING([for Node-API (napi) header directory])
            dnl First, npm may have installed node-addon-api, use npm to try find headers
            PTPM_VAR_SET_IF([NODEPM],
                    [AS_VAR_SET([ptpm_npm_prefix], [`$NODEPM config get prefix`])
                     PTPM_VAR_SET_IF([ptpm_npm_prefix],
                           [AS_VAR_SET([ptpm_nodenapi_modules_dir1],
                                       ["$ptpm_npm_prefix/lib/node_modules"])
                            AS_VAR_SET([ptpm_nodenapi_modules_dir2],
                                       ["`$NODEPM list -g | head -1`/node_modules"])
                            AS_VAR_SET([ptpm_nodenapi_dir],
                                       ["$ptpm_nodenapi_modules_dir1/node-addon-api"])
                            PTPM_FILE_IF(["$ptpm_nodenapi_dir/napi.h"],
                                         [AS_VAR_SET([JSNAPIEN], [1])])
                            PTPM_VAR_EMPTY_IF([JSNAPIEN],
                                [AS_VAR_SET([ptpm_nodenapi_dir],
                                            ["$ptpm_nodenapi_modules_dir2/node-addon-api"])
                                 PTPM_FILE_IF(["$ptpm_nodenapi_dir/napi.h"],
                                              [AS_VAR_SET([JSNAPIEN], [1])])])])])
            dnl Second, try Debian/Ubuntu node-addon-api package location to find headers
            AS_IF([PTPM_VAR_EMPTY_TEST([JSNAPIEN]) && PTPM_VAR_SET_TEST([DPKG])],
                  [PTPM_VAR_GREP_FILE_DIR([ptpm_nodenapi_dir], [$DPKG -L node-addon-api], [napi.h])
                   AS_IF([PTPM_VAR_SET_TEST([ptpm_nodenapi_dir]) &&\
                          PTPM_FILE_TEST(["$ptpm_nodenapi_dir/napi.h"])],
                         [AS_VAR_SET([JSNAPIEN], [1])])])
            dnl try defualt path on many Linux distrinutions
            PTPM_VAR_EMPTY_IF([JSNAPIEN],
                  [AS_VAR_SET([ptpm_nodenapi_dir], ["/usr/lib/node_modules/node-addon-api"])
                   PTPM_FILE_IF(["$ptpm_nodenapi_dir/napi.h"],
                         [AS_VAR_SET([JSNAPIEN], [1])])])
            PTPM_VAR_SET_IF([JSNAPIEN],
                [AS_VAR_SET([JSNAPIINC], ["-I$ptpm_nodenapi_dir"])
                 AC_MSG_RESULT([$ptpm_nodenapi_dir])],
                [AC_MSG_RESULT([not found])])
            PTPM_VAR_SET_IF([DPKG],
                dnl Debian node path
                [AS_VAR_SET([NODENAPI_SYS_MODULES],
                            ["/usr/lib/${build_cpu}-$build_os/nodejs"])
                 PTPM_CROSS([NODENAPI_SYS_MODULES])],
                dnl Other Linux ditributions
                [AS_VAR_SET([NODENAPI_SYS_MODULES],
                            ["/usr/lib/node_modules"])])
            AS_VAR_SET([ptpm_node_header_dirs],
                       ["/usr/include /usr/local/include"])

            #---------------------------------------------------------
            # Look for V8 settings
            AC_MSG_CHECKING([for V8 JavaScript v8.h])
            dnl if include dir is not specified we try to find it
            PTPM_VAR_SET_IF([ptpm_jsv8incdir],
                  [PTPM_FOR([d], [$ptpm_jsv8incdir],
                         [PTPM_FILE_IF(["$d/v8.h"],
                              [AS_VAR_SET([JSV8INC], ["-I$d"])
                               PTPM_FOR_BREAK])])],
                  dnl Search for v8 headers
                  [PTPM_FOR([n], [$ptpm_node_header_dirs],
                         [PTPM_FOR([m], [$n $n/node],
                                [PTPM_FOR([l], [$m $m/v8* $m/*/v8*],
                                    [PTPM_FILE_IF(["$l/v8.h"],
                                                    [AS_VAR_SET([JSV8INC], ["-I$l"])
                                                     AS_VAR_SET([JSV8EN], [1])
                                                     PTPM_FOR_BREAK([3])])])])])])
            AS_VAR_SET([ptpm_node_min], [12])
            AS_CASE([$SWIG_MINVER],
                    [4.2*|4.3*|4.4*],
                    [AS_VAR_SET([ptpm_node_max], [20])],
                    [AS_VAR_SET([ptpm_node_max], [26])])
            AS_IF([!PTPM_IN_RANGE([ptpm_nodejs_major_ver],
                                  [$ptpm_node_min],
                                  [$ptpm_node_max])],
                  [AS_UNSET([JSV8INC])
                   AS_UNSET([JSV8EN])])
            PTPM_VAR_EMPTY_IF([JSV8INC],
                  [AC_MSG_RESULT([not found])],
                  [AC_MSG_RESULT([$JSV8INC])
                   dnl check for V8 library
                   AC_MSG_CHECKING([for V8 JavaScript library])
                   AS_VAR_COPY([CPPFLAGS], [JSV8INC])
                   AS_VAR_SET([LIBS], ["-lv8"])
                   PTPM_FOR([d], [$ptpm_jsv8libdir ''],
                        [PTPM_VAR_SET_IF([d],
                                         [AS_VAR_SET([LDFLAGS], ["-L$d"])],
                                         [AS_UNSET([LDFLAGS])])
                         AC_LINK_IFELSE([AC_LANG_PROGRAM([$ptpm_c_include <v8.h>],
                                                         [v8::V8::Initialize();])],
                                        [AS_VAR_SET([JSV8LIB],
                                                    ["$LDFLAGS $LIBS"])
                                         PTPM_FOR_BREAK])])
                   PTPM_VAR_SET_IF([JSV8LIB],
                         [AC_MSG_RESULT([$JSV8LIB])],
                         [AC_MSG_RESULT([not found])])
                   AS_VAR_COPY([CPPFLAGS], [ptpm_keep_cppflags])
                   AS_VAR_COPY([LIBS], [ptpm_keep_libs])
                   AS_VAR_COPY([LDFLAGS], [ptpm_keep_ldflags])])
            AC_MSG_CHECKING([for JavaScript node.js header path])
            PTPM_FOR([n], [$ptpm_node_header_dirs],
                  [PTPM_FOR([m], [$n $n/node],
                         [PTPM_FILE_IF(["$m/node.h"],
                                       [AS_VAR_COPY([JS_NODE_DIR], [m])
                                        PTPM_FOR_BREAK([2])])])])
            PTPM_VAR_SET_IF([JS_NODE_DIR],
                  [AC_MSG_RESULT([$JS_NODE_DIR])],
                  [AC_MSG_RESULT([not found])
                   AS_UNSET([JSV8EN])
                   AS_UNSET([JSNAPIEN])])
           ])

     #----------------------------------------------------------------
     # Look for JavaScriptCore (Webkit) settings
     AS_IF([PTPM_VAR_EMPTY_TEST([ptpm_jscoreincdir]) &&\
            PTPM_VAR_EMPTY_TEST([ptpm_jscorelib])],
           [PTPM_VAR_SET_IF([PKG_CONFIG],
                [AC_MSG_CHECKING([for JavaScriptCore/Webkit])
                 PTPM_FOR([n], [4.1 4.0],
                       [AS_IF([$PKG_CONFIG javascriptcoregtk-$n PTPM_DUMP_ERR],
                              [AS_VAR_SET([JSCLIB],
                                          [`$PKG_CONFIG --libs javascriptcoregtk-$n`])
                               AS_VAR_SET([JSCINC],
                                          [`$PKG_CONFIG --cflags-only-I javascriptcoregtk-$n`])
                               AS_VAR_SET([JSCVER],
                                          [`$PKG_CONFIG --modversion javascriptcoregtk-$n`])
                               AS_VAR_COPY([CPPFLAGS], [JSCINC])
                               AS_VAR_COPY([LIBS], [JSCLIB])
                               AC_LINK_IFELSE([AC_LANG_PROGRAM([$ptpm_c_include <JavaScriptCore/JavaScript.h>],
                                                               [JSGlobalContextCreate(NULL)])],
                                              [AS_VAR_SET([JSCEN], [1])
                                               PTPM_FOR_BREAK])])])
                 AS_VAR_COPY([CPPFLAGS], [ptpm_keep_cppflags])
                 AS_VAR_COPY([LIBS], [ptpm_keep_libs])
                 PTPM_VAR_EMPTY_IF([JSCEN],
                       [AC_MSG_RESULT([not found])],
                       [AC_MSG_RESULT([version $JSCVER])
                        AC_MSG_CHECKING([for JavaScriptCore/Webkit include flags])
                        AC_MSG_RESULT([$JSCINC])
                        AC_MSG_CHECKING([for JavaScriptCore/Webkit link flags])
                        AC_MSG_RESULT([$JSCLIB])])])],
           [PTPM_VAR_EMPTY_TEST([ptpm_jscoreincdir]) ||\
            PTPM_VAR_EMPTY_TEST([ptpm_jscorelib])],
           [AC_MSG_ERROR([Either both or none of --with-jcoreinc --with-jscorelib should be specified])],
           [AC_MSG_CHECKING([for JavaScriptCore/Webkit include flags])
            AS_VAR_SET([JSCINC], ["-I$ptpm_jscoreincdir"])
            AC_MSG_RESULT([$JSCINC])
            AC_MSG_CHECKING([for JavaScriptCore/Webkit link flags])
            AC_MSG_RESULT([$ptpm_jscorelib])
            AS_VAR_COPY([JSCLIB], [ptpm_jscorelib])
            AS_VAR_SET([JSCEN], [1])])
    ])

AC_SUBST([JAVASCRIPT])
AC_SUBST([NODEJS])
AC_SUBST([NODEPM])
AC_SUBST([NODEJS_VER])
AC_SUBST([JS_NODE_DIR])
AC_SUBST([NODENAPI_SYS_MODULES])
AC_SUBST([JSV8INC])
AC_SUBST([JSV8LIB])
AC_SUBST([JSV8EN])
AC_SUBST([JSNAPIINC])
AC_SUBST([JSNAPIEN])
AC_SUBST([JSCINC])
AC_SUBST([JSCLIB])
AC_SUBST([JSCVER])
AC_SUBST([JSCEN])

#----------------------------------------------------------------
# Report wrapper languages
AS_UNSET([SKIP_TCL])
AS_UNSET([SKIP_PYTHON3])
AS_UNSET([SKIP_PERL5])
AS_UNSET([SKIP_RUBY])
AS_UNSET([SKIP_PHP])
AS_UNSET([SKIP_LUA])
AS_UNSET([SKIP_GO])
AS_UNSET([SKIP_JAVA])
AS_UNSET([SKIP_JAVASCRIPT])

PTPM_VAR_SET_IF([SWIG_MINVER],
  [AS_IF([PTPM_VAR_EMPTY_TEST([TCL_INC_FLAGS]) ||\
          PTPM_VAR_EMPTY_TEST([TCL_MINVER]) ||\
          PTPM_VAR_EMPTY_TEST([TCL_SITE])],
         [AS_VAR_SET([SKIP_TCL], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([PY3_SITE]) ||\
          PTPM_VAR_EMPTY_TEST([PY3_INC_FLAGS]) ||\
          PTPM_VAR_EMPTY_TEST([PY3_LIB_FLAGS]) ||\
          PTPM_VAR_EMPTY_TEST([PY3_EXT])],
         [AS_VAR_SET([SKIP_PYTHON3], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([PERL5_SITE]) ||\
          PTPM_VAR_EMPTY_TEST([PERL5_INC_FLAGS])],
         [AS_VAR_SET([SKIP_PERL5], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([RUBY_INC_FLAGS]) &&\
          PTPM_VAR_EMPTY_TEST([RUBY_LIB_FLAGS])],
         [AS_VAR_SET([SKIP_RUBY], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([PHP_INCDIR]) ||\
          PTPM_VAR_EMPTY_TEST([PHP_INC_FLAGS]) ||\
          PTPM_VAR_EMPTY_TEST([ptpm_phpdir])],
         [AS_VAR_SET([SKIP_PHP], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([LUA_BIN]) &&\
          PTPM_VAR_EMPTY_TEST([LUA_VERS])],
         [AS_VAR_SET([SKIP_LUA], [1])])
   PTPM_VAR_EMPTY_IF([GO_MINVER], [AS_VAR_SET([SKIP_GO], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([JAR]) ||\
          PTPM_VAR_EMPTY_TEST([JAVAC]) ||\
          PTPM_VAR_EMPTY_TEST([JAVAINC]) ||\
          PTPM_VAR_EMPTY_TEST([JAVA_MINVER]) ||\
          PTPM_VAR_EMPTY_TEST([JAVA_JNI_DIR])],
         [AS_VAR_SET([SKIP_JAVA], [1])])
   AS_IF([PTPM_VAR_EMPTY_TEST([JAVASCRIPT]) || {  dnl any JavaScript
          PTPM_VAR_EMPTY_TEST([JSCEN]) &&         dnl JavaScriptCore
          PTPM_VAR_EMPTY_TEST([JSV8EN]) &&        dnl V8
          PTPM_VAR_EMPTY_TEST([JSNAPIEN]) ; }],   dnl napi
         [AS_VAR_SET([SKIP_JAVASCRIPT], [1])])
  ],
  [AS_VAR_SET([SKIP_TCL], [1])
   AS_VAR_SET([SKIP_PYTHON3], [1])
   AS_VAR_SET([SKIP_PERL5], [1])
   AS_VAR_SET([SKIP_RUBY], [1])
   AS_VAR_SET([SKIP_PHP], [1])
   AS_VAR_SET([SKIP_LUA], [1])
   AS_VAR_SET([SKIP_GO], [1])
   AS_VAR_SET([SKIP_JAVA], [1])
   AS_VAR_SET([SKIP_JAVASCRIPT], [1])
  ])

AC_SUBST([SKIP_TCL])
AC_SUBST([SKIP_PYTHON3])
AC_SUBST([SKIP_PERL5])
AC_SUBST([SKIP_RUBY])
AC_SUBST([SKIP_PHP])
AC_SUBST([SKIP_LUA])
AC_SUBST([SKIP_GO])
AC_SUBST([SKIP_JAVA])
AC_SUBST([SKIP_JAVASCRIPT])

#----------------------------------------------------------------
# End
AC_OUTPUT
