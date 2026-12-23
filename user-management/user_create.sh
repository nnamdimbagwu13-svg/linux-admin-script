#!/bin/bash

#To get the username input
read -p 'username:' uservar

#To confirm that the user exists 

user_identification (){
       id $uservar &>/dev/null
	
} 


# If statement to bring out information about the user and create the user if it doesn't already exist 

if user_identification;
then
	home_directory=$( eval echo ~$uservar )

	created_objects=$( sudo find $home_directory  -user $uservar -type f 2>/dev/null | wc -l )

	
	group_membership=$( id -Gn $uservar  | tr ' ' '\n' | grep -Ev "^$uservar$")
	
	creation_information=$( cat audit.log | grep $uservar )

echo =========================
echo
echo "Home directory: $home_directory"
echo
echo =========================
echo
echo "Owned objects: $created_objects"
echo
echo ==========================
echo
echo -e "Groups: \n$group_membership"
echo
echo ==========================
echo
echo -e "Creation information: \n$creation_information"
echo
echo ===========================

else
	echo This user doesn\'t exist 
	echo
	read -p 'Creat this user (y/n):' ans
	  	if [ "$ans" == "n" ]
		then 
		
			echo Run script again with a valid username!
		
		elif [ "$ans" == "y" ]
		then
		
			sudo useradd -m $uservar
			
			prove=$(id $uservar)

			echo  "This user has been created"
			echo
			echo -e "The user id is \n\n$prove"
			echo "$uservar created  :  $(date "+%F %T")" >> audit.log

	fi
fi


