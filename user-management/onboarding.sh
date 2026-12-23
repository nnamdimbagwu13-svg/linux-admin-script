#!/bin/bash

group_exists () {

	getent group "$grpvar" &>/dev/null
	
}

user_exists () {

	id "$uservar" &>/dev/null
}

special_mix="ABCDEFGHIJKLMNPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()_+=-?><.,:;{}[]~"

generate_password () {

	result=""
	
	for (( i=0; i<12; i++ )); do

		result+=${special_mix:RANDOM%${#special_mix}:1}

		done

		echo "$result"
	}

password=$(generate_password)

condition_string () {
		sudo useradd -m "$uservar" && 
		echo ""$uservar":"$password"" | sudo chpasswd && 
		sudo usermod -aG "$grpvar" "$uservar" && 
		sudo mkdir -p /srv/"$grpvar" && 
		sudo chgrp "$grpvar" /srv/"$grpvar" &&  

		dir="/srv/$grpvar"

		verify=$( stat -c "%G" "$dir" )

	if [ "$verify" = "$grpvar" ]; then 
		
		case $perm in 
			
			1) 
				sudo chmod "550" "$dir"
				;;
			2) 
				sudo chmod "770" "$dir"
				;;
		esac
	else 
		echo "That group is not the owner of the directrory"
		
		exit 1
	       	
	fi &&
	
		free=$(stat -c "%A" /srv/"$grpvar") && 
	
		echo "User "$uservar" created : Group = "$grpvar" : Directory = /srv/"$grpvar"  : Permissions = "$free"" >> onboarding.log

}

rollback () {
	sudo userdel "$uservar" 2>/dev/null
       	
	sudo groupdel "$grpvar" 2>/dev/null

	sudo rm -rf "$dir" 2>/dev/null  
}


read -p "USERNAME:" uservar

if user_exists; then 

	echo "This user already exists"

	exit 1
fi


echo

read -p "ADD TO GROUP?:" grpvar

echo 

echo -e "PERMISSION FOR USER?: \n1) read only \n2) read and write"

read -p "PERMISSION:" perm



if group_exists && ! user_exists; then
	
	if condition_string; then
		
		echo "Setup completed"
	else 
		rollback

		echo "setup failed"
	fi


elif ! group_exists; then

	read -p "Create group? (y/n):" ans 
	
	case "$ans" in
		Y|y)
			sudo groupadd $grpvar && 
				
		if condition_string; then
		
			echo "Setup completed"
		else 
			rollback

			echo "setup failed"
			
		fi
	
			;;
		N|n) 
			echo "Run script with a Valid group"
			;;
		*)
			echo "Not a valid input"
			;;
	esac


fi







		

