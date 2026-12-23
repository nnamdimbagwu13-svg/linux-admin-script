#!/bin/bash

echo "What kind of password do you want:"
echo
echo -e "1) letters only \n2) numbers only \n3) mixed \n4) mixed with special characters"
echo
read -p "your option:" option
echo
read -p "How many characters long:" char
echo
read -p "USED FOR:" lock

#Ensuring valid input

if [[ ! "$option" =~ ^[1-4]$ ]]; 
then
	
	echo "Enter valid input (1-4)."
	exit 1
fi

if [[ ! "$char" =~ ^[0-9]+$ ]] || [ "$char" -lt 1 ]; then
	echo "Enter a valid character length (1 or higher)."
	exit 1
fi

#The actual logic
only_letters="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

only_numbers="0123456789"

mixed_values="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"

special_mix="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789#@!%$^*&:~+-_="

		 
generate_password () {
	local charset=$1
	local passwords=()

	for (( p=0; p<5; p++ )); do
		local result=""
		for (( i=0; i<char; i++ )); do
			result+=${charset:RANDOM%${#charset}:1}
			done
			passwords+=("$result")
		done
		
		for (( i=0; i<5; i++ )); do
			echo "$((i+1))) ${passwords[$i]}"
		done

		echo

		read -p "CHOOSE PASSWORD (1-5): " choice

		if [[ ! "$choice" =~ ^[1-5]$ ]]; then
			echo "Invalid choice. Exiting without saving."
			exit 1
		fi

		local selected=${passwords[$((choice-1))]}

		echo "PASSWORD: $selected GENERATED: $(date +%T) USED: $lock" >> passwords.txt

		echo "saved to passwords.txt"
	}

#case conditional statement that is to handle whatever version of password the user want to generate 

case "$option" in
	1)
		generate_password "$only_letters"
		;;
	2)
		generate_password "$only_numbers"
		;;
	3)
		generate_password "$mixed_values"
		;;
	4)
		generate_password "$special_mix"
		;;
	*)
		echo "Enter a valid input"
esac


