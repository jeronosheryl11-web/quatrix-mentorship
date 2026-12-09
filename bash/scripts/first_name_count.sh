#!/bin/bash
File=".test.student.csv" 
if [ -z "$1" ]; then
  echo "Usage: $0 <first_name>"
   exit 1
fi
if [ ! -f "$File" ]; then
   echo "Error: $File not found "
   exit 1
fi
cut -d ";" -f2 "$File" | awk -v name="$1" '$1 == name {n++} END {print n+o}'


