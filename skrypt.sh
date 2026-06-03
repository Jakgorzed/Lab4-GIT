#!/bin/bash

if [ "$1" == "--date" ]; then
    date

elif [ "$1" == "--logs" ]; then

    liczba=100

    if [ ! -z "$2" ]; then
        liczba=$2
    fi

    for ((i=1;i<=liczba;i++))
    do
        echo "Nazwa pliku: log$i.txt" > log$i.txt
        echo "Skrypt: skrypt.sh" >> log$i.txt
        echo "Data: $(date)" >> log$i.txt
    done

elif [ "$1" == "--help" ]; then

echo "Dostepne opcje:"
echo "--date"
echo "--logs"
echo "--logs liczba"
echo "--help"

fi
