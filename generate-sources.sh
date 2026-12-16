#!/bin/bash

#
# Copyright (c) 2021-2024. Bernard Bou.
#

set -Eeo pipefail

source define_colors.sh

outdir="$1"
[ "$#" -eq 0 ] || shift
if [ "${outdir}" == "" ]; then
  outdir="sql"
fi

jar=generator-uber.jar
if [ ! -e "${jar}" ]; then
  if [ ! -e "target/${jar}" ]; then
    echo "Non existing uber jar" >&2
    exit 1
    fi
  ln -s "target/${jar}" .
  fi
if [ ! -e "${jar}" ]; then
  echo "Non existing uber jar" >&2
  exit 2
  fi
java -ea -cp "${jar}" org.oewntk.sql.out.SourcesGenerator "${outdir}"
