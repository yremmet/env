#!/bin/zsh

if [[ "$0" == "-bash" ]] ; then
  include_path="${include_path:-$HOME/env/shell}"
else
  include_path=$(dirname "$0")
fi
. ${include_path}/alias.sh
. ${include_path}/function.sh
