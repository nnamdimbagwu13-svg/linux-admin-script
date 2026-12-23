#!/bin/bash

#The function to display the menu, decied to save it to a function so i could call it to the loop

menu_options () {

echo -e  "1) Check status of a service \n2) Start a service \n3) Stop a service \n4) restart a service \n5) view last 20 lines a service log \n6) exit"
echo
read -p "SERVICE OPTION:" SERVICE

}

check_status () {
	local NAME

	read -p "WHAT SERVICE:" NAME

	sudo systemctl status $NAME &>/dev/null
	
	if [ $? -eq 0 ]; then
		
		echo "$NAME restart: SUCCEEDED TIME: $(date +%T)" | tee -a service_manager.log
	else
		echo "$NAME restart: FAILED TIME: $(date +%T)" | tee -a service_manager.log
	fi

}

start_service () {
	local NAME

	read -p "WHAT SERVICE:" NAME

	sudo systemctl start $NAME &>/dev/null
	
	if [ $? -eq 0 ]; then
		
		echo "$NAME restart: SUCCEEDED TIME: $(date +%T)" | tee -a service_manager.log
	else
		echo "$NAME restart: FAILED TIME: $(date +%T)" | tee -a service_manager.log
	fi

}

restart_service () {
	local NAME

	read -p "WHAT SERVICE:" NAME

	sudo systemctl restart $NAME &>/dev/null
	
	if [ $? -eq 0 ]; then
		
		echo "$NAME restart: SUCCEEDED TIME: $(date +%T)" | tee -a service_manager.log
	else
		echo "$NAME restart: FAILED TIME: $(date +%T)" | tee -a service_manager.log
	fi

}

stop_service () {
	local NAME

	read -p "WHAT SERVICE:" NAME

	sudo systemctl stop $NAME &>/dev/null
	
	if [ $? -eq 0 ]; then
		
		echo "$NAME restart: SUCCEEDED TIME: $(date +%T)" | tee -a service_manager.log
	else
		echo "$NAME restart: FAILED TIME: $(date +%T)" | tee -a service_manager.log
	fi

}

view_service () {
	local NAME
	
	read -p "WHAT SERVICE:" NAME

	sudo journalctl -u $NAME -n 20 
	
	if [ $? -eq 0 ]; then
		
		echo "$NAME restart: SUCCEEDED TIME: $(date +%T)" | tee -a service_manager.log
	else
		echo "$NAME restart: FAILED TIME: $(date +%T)" | tee -a service_manager.log
	fi


}


#case statement for the script 

while true
do
	menu_options 

case $SERVICE in 
	1)
		check_status 
		;;
	2)
		start_service
		;;
	3)
		stop_service
		;;
	4)
		restart_service
		;;
	5)
		view_service
		;;
	6)
		echo "GOODBYE"
		break
		;;
	*)
		echo "INVALID OPTION"
		;;
esac
done





	     

