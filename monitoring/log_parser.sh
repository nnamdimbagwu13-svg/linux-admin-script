#!/bin/bash


LOG_FILE=$1

validate () {

	if [[ -z $LOG_FILE || $# -gt 1 || ! -r $LOG_FILE ]]; then

		return 2
	fi

}

validate "$@"

code=$?

if [ $code -eq 2 ]; then 

	echo "Enter valid argument"

	exit 1

fi 



log_summary () {

	review=$(grep -E -i 'error|info|warn' $LOG_FILE | sort | uniq -c | sed 's/$/ occurrences/' )

	echo "$review"


	latest=$( cat $LOG_FILE | grep -E -i 'error' | tail -n 5  ) 
	
	alt=$(cat $LOG_FILE | grep -E -i 'error')

	test2=$(grep -E -i 'error' $LOG_FILE | wc -l)
	
	if [ $test2 -eq 0 ]; then 

		echo

		echo "There are no errors in this log"

		return 0

	elif (( $test2 > 0 && $test2 < 5 )); then 

		echo -e "Latest error occurrences are less than 5, here is list of all errors\n			\n$alt"

		return 1
 	
	else
		echo
		echo -e  "These are the latest 5 error messages\n\n$latest"

	fi
	

}


	log_summary	





