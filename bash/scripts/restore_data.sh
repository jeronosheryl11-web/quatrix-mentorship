#!/bin/env bash

for dir in .sampledata/{A-F,G-L,M-R,S-Z}
do
   for file in "$dir"/*.txt
   do 
      if  [ -f "$file" ]; then
           mv "$file" .sampledata/
      fi
   done
done
rmdir .sampledata/{A-F,G-L,M-R,S-Z}
echo "Restore complete!"
