#!/bin/bash

echo "Enter a decimal number: "
read decimal_num

if ! [[ "$decimal_num" =~ ^[0-9]+$ ]]; then
	echo "Error: Please enter a valid positive integer."
	exit 1
fi


binary_num=$(echo "obase=2;$decimal_num" | bc)

echo "The binary equivalent of $decimal_num is: $binary_num"


