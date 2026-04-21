#!/bin/bash
#
read -p "Enter path for control:" pathcheck
if [ ! -d "$pathcheck"]; then
    echo  "Error path not found"
    exit 1
fi
read -p "Enter path for summ:" pathsumm
mkdir -p "$pathsum"
name_file=$pathsumm/$(basename "$pathcheck")-"md5sum.txt"

for file in "$pathcheck"/*; do
    if [ -f "$file" ]; then
        md5sum "$file" >> "$name_file"
    fi
done
echo "MD5 checksums have been saved to $name_file"        