#!/bin/bash

#MYSQL TO HTML

set -Eeo pipefail

out=-
in=-
xsls="mysql2html.xsl"

for xsl in $xsls; do
	./xsl-transform.sh $in $out "$xsl" html
	read -r
done
