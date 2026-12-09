#!/bin/bash
set -euo pipefail

cat << 'EOF'
This will permanently delete:
 - the .sampledata folder
 - all .test.*.csv files
EOF

read -r -p "Are you sure? (y/N) " answer
 
case "$answer" in
    [Yy]|[Yy][Ee][Ss])
        rm -rf .sampledata
        rm -f .test.*.csv
        echo "Cleanup done."
        ;;
    *)
        echo "Cleanup Cancelled."
        exit 1
        ;;
esac
