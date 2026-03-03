#!/bin/bash
while IFS= read -r file; do
   cp -r "$file" .
done < list.txt
