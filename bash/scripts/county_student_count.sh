#!/bin/bash
if [ -z "$1" ]; then 
   echo "Usage: $0 <county_id>";
    exit 1;
fi
cut -d';' -f4 .test.student.csv | grep -c "^$1$"
