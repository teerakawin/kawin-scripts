AC_INIT([kawin-scripts], [1.0.0], [teerakawin.d@gmail.com])
AC_CONFIG_SRCDIR([lfs-manual/lfs-manual.sh])
AC_CONFIG_AUX_DIR([build-aux])
AC_PREFIX_DEFAULT([/usr/local])

AM_INIT_AUTOMAKE([foreign])

AC_PROG_INSTALL

AC_PATH_PROG([BASH_PATH], [bash])
AS_IF([test -z "$BASH_PATH"], [
    AC_MSG_ERROR([Bash is required but was not found])
])

AC_PATH_PROG([XDG_OPEN], [xdg-open])
AS_IF([test -z "$XDG_OPEN"], [
    AC_MSG_ERROR([xdg-open from xdg-utils is required but was not found])
])

AC_PATH_PROG([A2X], [a2x])
AS_IF([test -z "$A2X"], [
    AC_MSG_WARN([a2x was not found; the man page cannot be generated])
])

AC_CONFIG_FILES([Makefile])
AC_OUTPUT
