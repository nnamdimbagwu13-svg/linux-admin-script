#!/bin/bash 

if [ "$1" == "--help" ]; then 
echo "This script is used to check the general status of the argus server
To run it type ./sage-monitor.sh into the terminal and it will produce a report that will be displayed to your terminal while also being saved to /sage.health/logs/health-date.txt with date being the day you ran the script. 
For the services that will be checked by the script it can be edited in service.txt then the updated list will be run"
exit 1
fi

STATUS_OK=0
STATUS_WARN=1
STATUS_CRIT=2

server_information () {
	device=$(hostname)
	sol=$(date)
	run=$(uptime)
	avg=$(cat /proc/loadavg | awk '{print $1}')

echo -e "HOSTNAME: $device \nDATE: $sol \nUPTIME: $run \nLOAD: $avg"

} 

ram_memory () {
	memory=$(free -hw | awk '/Mem:/ {print "TOTAL:  " $2; print "USED:  " $3; print "AVAILABLE RAM:  " $8}')
	percent=$(free -w | awk '/Mem:/ {print "PERCENTAGE USED:  " ($3 / $2) * 100 "%"}')
	value=$(free -w | awk '/Mem:/ {print ($3 / $2) * 100}')

	echo -e "$memory \n\n$percent"
	
	if (( $(echo "$value > 42" | bc -l) )); then 
		
		echo "[CRITICAL] Memory is full!"
		return $STATUS_CRIT
		

	else
		echo "Memory: $value% - OK"
		return $STATUS_OK
	
	fi
}

disk_space () {
	
	
	df -h / /srv | awk '(NR==2 || NR==3) {print "--disk:" "---" $6; print "SIZE: " $2; print "USED: " $3; print "AVAIl: " $4; print "USED%: " $5 }' | tr -d '%' &&
		echo
	
	df -h | awk 'BEGIN { overall = 0 
}
$NF == "/" || $NF == "/srv" {clean_value = $5; gsub ("%", "", clean_value);

	if (clean_value >= 95) {print $NF " is CRITICAL "
		if (overall < 2)
			overall =2
}
else if (clean_value >= 70) {print $NF " almost full WARNING "
	if (overall < 1 )
		overall = 1
}
else{
	print $NF " is OK "
}

}
END { 
	exit overall
}'


   
}

service_status () {
	
	while IFS= read -r service
	do
		[ -z "$service" ] && continue 

		systemctl status $service &> /dev/null

	if [ $? -eq 0 ]; then 
	echo "$service : RUNNING"
	else
	echo "$service : STOPPED"
	fi
done < service.txt
}

live_ports () {
	
	nc -zvw 1 192.168.1.108 20-5000 2>&1 | awk '/succeeded/ {print "LISTENING PORT FOUND: " $4}'
}

network_display () {
	interface=$(ip -br a | awk 'NR==2 {print $1}')
	ipv4=$(hostname -I)
	gate=$(networkctl status enp0s3 | awk '/Gateway:/ {print $2}')&&
	
	echo "NETWORK INTERFACE: "$interface""
	echo "IP ADDRESS: "$ipv4""
	echo "DEFAULT GATEWAY:"$gate""

		ping -c 1 "$gate" &> /dev/null

	if [ $? -eq 0 ]; then 
		echo "CONNECTIVITY - UP"
	else 
		echo "CONNECTIVITY - DOWN"
		fi
	}

running_process () {

	ps aux --sort=-%cpu,-%mem | head -n 11

}

health_status () {
echo =====================
echo SAGE HEALTH REPORT
echo =====================
echo
echo "-----server info-----"
echo
server_information
echo 
echo "------RAM info-------"
echo
ram_memory
echo
echo "-------disk space-----"
echo
disk_space
echo
echo "-------service status----"
echo
service_status
echo
echo "-----Active ports--------"
echo
live_ports
echo
echo "-----network info---------"
network_display
echo
echo "-------Top processes------"
running_process
}
LOG_DIR="/home/sage/sage.health/logs"
LOG_FILE="/home/sage/sage.health/logs/health-$(date +%F).txt"
mkdir -p "$LOG_DIR"
health_status | tee -a "$LOG_FILE"

FINAL_STATUS=$STATUS_OK

for check_function in disk_space ram_memory; do
	
	$check_function &>/dev/null

	current_status=$?

	if [ $current_status -gt $FINAL_STATUS ]; then 
		FINAL_STATUS=$current_status 
	fi
done

case $FINAL_STATUS in
	$STATUS_CRIT)
	echo "CRITICAL. One or more vital metrics are compromised!"
	exit 2
	;;
    	$STUTUS_WARN)
		echo "WARNING. Systems are running, but performance is degrad"
		exit 1
		;;
	$STATUS_OK)
		echo "SUCCESS. All monitored systems are operating normally."
		exit 0
		;;
	*)
		echo "UNKNOW. An unexpected or unhandled exit state occured"
		exit 3
		;;
esac


