#!/bin/bash

echo "Enter a decimal number: "
read decimal_num

if ! [[ "$decimal_num" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid positive integer."
    exit 1
fi


base5_num=$(echo "obase=5; $decimal_num" | bc)

echo "The base 5 equivalent of $decimal_num is: $base5_num"

