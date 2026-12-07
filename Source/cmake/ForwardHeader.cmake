# Usage: cmake -DSRC=<header> -DDST=<forwarding header> -P ForwardHeader.cmake
#
# Added 2026-12-08 (not upstream). Writes <DST> as a one-line header that includes
# <SRC> by absolute path: what WEBKIT_SYMLINK_FILES makes on a Windows host that
# cannot create symbolic links (see WebKitMacros.cmake).

file(REMOVE "${DST}")
file(WRITE "${DST}" "#include \"${SRC}\"
")
