#!/bin/bash

# histry |grep $1をするだけ
if [ -z "$1" ]; then
 echo "use $0 searchWord"
 exit 1
fi

HISTORY_FILE_PATH="$HOME/.bash_history"

# sudo処理
if [ -n "$SUDO_USER" ]; then
 HISTORY_FILE_PATH="$SUDO_USER/.bash_history"
fi 
grep -i  "$1" "$HISTORY_FILE_PATH"

