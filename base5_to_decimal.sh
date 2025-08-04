#!/bin/bash

echo "Enter a base 5 number: "
read base5_num


if ! [[ "$base5_num" =~ ^[0-4]+$ ]]; then
	echo "Error: Please enter a valid base 5 number (only digits 0-4)."
	exit 1
fi

decimal_num=$(echo "ibase=5; $base5_num" | bc)

echo "The decimal equivalent of base 5 number $base5_num is : $decimal_num"
