#!/bin/bash

s=".test.student.csv"
c=".test.school.csv"
echo "students: $( wc -l <$s)"
echo "no phone number: $(cut -d ';' -f3 $s | grep -c '^$')"
echo " no middle intial: $(cut -d ';' -f2 $s | grep -vc '.')"
echo "Duplicate Emails: $(cut -d ';' -f6 $s | sort | uniq -d | wc -l)"
echo "number of school id: $(cut -d ';' -f5 $s | grep -vxFf <(cut -d ';' -f1 $c) | wc -l)" 


