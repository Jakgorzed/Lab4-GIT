#!/bin/bash

# DATE
if [ "$1" == "--date" ] || [ "$1" == "-d" ]; then
    date

# LOGS
elif [ "$1" == "--logs" ] || [ "$1" == "-l" ]; then

    count=100

    if [ ! -z "$2" ]; then
        count=$2
    fi

    for ((i=1;i<=count;i++))
    do
        echo "Plik log$i.txt" > log$i.txt
        echo "Skrypt: skrypt.sh" >> log$i.txt
        echo "Data: $(date)" >> log$i.txt
    done

# HELP
elif [ "$1" == "--help" ] || [ "$1" == "-h" ]; then

    echo "DOSTEPNE OPCJE:"
    echo "--date / -d"
    echo "--logs / -l [ilosc]"
    echo "--help / -h"
    echo "--init"
    echo "--error / -e"

fi
