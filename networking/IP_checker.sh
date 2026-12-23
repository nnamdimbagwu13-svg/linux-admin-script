#/bin/bash

#verify the argument provided
if [ -z "$1" ]; then 
	echo "Usage: $0 ip_list.txt"
	exit 1
fi

# verify if the file exists
if [ ! -f "$1" ]; then
	echo "File not found: $1"
	exit 1
fi

#verify file is not empty 
if [ ! -s "$1" ]; then
	echo "File is empty"
	exit 1
fi

#setup
up=0
down=0
Report="/home/sage/network_$(date +%Y-%m-%d).txt"
printf "%-15s %-10s\n" "IP ADDRESS" "STATUS" | tee -a $Report
printf "%-15s %-10s\n" "----------" "------" | tee -a $Report

#The functioning loop
while IFS= read -r ip_addr
do
	 [ -z "$ip_addr" ] && continue

	#ping the ip addresses

	ping -c 1 "$ip_add"r &>/dev/null

	if [ $? -eq 0 ]; then
	       
		printf "%-15s %-10s\n" "$ip_addr" "UP" | tee -a $Report	
		
		(( up++ ))

	elif [ $? -eq 1 ]; then 
			printf "%-15s %-10s\n" "$ip_addr" "DOWN"| tee -a $Report
			
			(( down++ ))
		
	fi
 
done < "$1"

echo
echo "Total UP: $up"
echo "Total down: $down"






	


 
