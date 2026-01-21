#!/bin/bash
while IFS= read -r file; do
   cp "$file" .
done < list.txt
