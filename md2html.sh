#!/bin/sh -ex

mkdir -p doc

for file in *.md
do
	marked --gfm -o doc/$file.html $file
done
