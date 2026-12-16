#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_colors.sh

modules="wn"

for m in ${modules}; do
  echo -e "${Y}${m}${Z}"
  templates_home="src/main/resources/${m}/sqltemplates"

  for op in create index anchor cleanup reference; do
    echo -e "${C}${op}${Z}"
    for f in "${templates_home}"/mysql/"${op}"/*.sql; do
      b=$(basename "${f}")
      if [ -e "${f}" ]; then
        echo -e "${M}${b}${Z}"
      fi
    done
  done
done
