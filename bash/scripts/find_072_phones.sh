#!/bin/bash
awk -F';' '$0 ~/072/ {print $0}' .test.student.csv
