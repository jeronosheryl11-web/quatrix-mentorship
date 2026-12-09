#!/bin/bash

mkdir -p .sampledata/{A-F,G-L,M-R,S-Z}
for file in .sampledata/*.txt;
do
   [ -f "$file" ] || continue
   name=$(basename $file)
   firstname=$(echo $name | cut -d'_' -f2)
   firstcharacter=${firstname:0:1}
 case "$firstcharacter" in 
[A-F])  mv "$file" .sampledata/A-F/;;
[G-L])  mv "$file" .sampledata/G-L/;;
[M-R])  mv "$file" .sampledata/M-R/;;
[S-Z])  mv "$file" .sampledata/S-Z/;;
esac
done

echo "Files organized successfully!"
