#!/bin/bash

# HELP
if [ "$1" == "--help" ] || [ "$1" == "-h" ]; then
    echo "Dostepne opcje:"
    echo "--date | -d"
    echo "--logs [n] | -l [n]"
    echo "--help | -h"
    echo "--init"
    echo "--error [n] | -e [n]"
    exit 0
fi

# DATE
if [ "$1" == "--date" ] || [ "$1" == "-d" ]; then
    date
    exit 0
fi

# LOGS
if [ "$1" == "--logs" ] || [ "$1" == "-l" ]; then

    liczba=100

    if [ ! -z "$2" ]; then
        liczba=$2
    fi

    for ((i=1;i<=liczba;i++))
    do
        mkdir -p logs
        echo "plik: log$i.txt" > logs/log$i.txt
        echo "skrypt: skrypt.sh" >> logs/log$i.txt
        echo "data: $(date)" >> logs/log$i.txt
    done

    exit 0
fi

# INIT
if [ "$1" == "--init" ]; then
    git clone $(git config --get remote.origin.url)
    export PATH=$PATH:$(pwd)
    echo "Repo sklonowane i PATH ustawione"
    exit 0
fi

# ERROR
if [ "$1" == "--error" ] || [ "$1" == "-e" ]; then

    liczba=100

    if [ ! -z "$2" ]; then
        liczba=$2
    fi

    for ((i=1;i<=liczba;i++))
    do
        mkdir -p error$i
        echo "error file $i" > error$i/error$i.txt
    done

    exit 0
fi
