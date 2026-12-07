#!/bin/bash

# Check if a filename was provided
if [ "$#" -lt 1 ]; then
    echo "Usage: ./compile.sh <filename.c> [optional: run]"
    exit 1
fi

SOURCE="$1"
# Strip the .c extension to create the executable name
OUTPUT="${SOURCE%.c}"

# Compile with warnings enabled and link the math library (-lm)
gcc -Wall -Wextra -g "$SOURCE" -o "$OUTPUT" -lm

# Check if gcc succeeded (exit status 0) before running
if [ $? -eq 0 ]; then
    if [ "$#" -gt 1 ] && [ "$2" = "run" ]; then
        echo "Compilation successful! Running ./$OUTPUT..."
        echo "----------------------------------------"
            "./$OUTPUT"
    echo "----------------------------------------"
    else
        echo "Compilation successful! Executable created: $OUTPUT"
    fi
else
    echo "Compilation failed."
    exit 1
fi