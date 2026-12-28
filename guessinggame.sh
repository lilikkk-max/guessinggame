#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

correct=$(count_files)

echo "How many files are in the current directory?"
read guess

while [ "$guess" -ne "$correct" ]
do
    if [ "$guess" -lt "$correct" ]
    then
        echo "Too low!"
    else
        echo "Too high!"
    fi

    echo "Try again:"
    read guess
done

echo "Congratulations!"