#!/bin/sh
# Script to run tests
#
# Version: 20260714

if [ -f "${PWD}/libfdatetime/.libs/libfdatetime.1.dylib" ] && [ -f ./pyfdatetime/.libs/pyfdatetime.so ]
then
    install_name_tool -change /usr/local/lib/libfdatetime.1.dylib "${PWD}/libfdatetime/.libs/libfdatetime.1.dylib" ./pyfdatetime/.libs/pyfdatetime.so
fi

make check-build > /dev/null

# shellcheck disable=SC2068
make check $@
RESULT=$?

if [ ${RESULT} -ne 0 ]
then
    find . -name \*.log -path \*.dir/\*/\*.log -print -exec cat {} \;
fi
exit ${RESULT}

