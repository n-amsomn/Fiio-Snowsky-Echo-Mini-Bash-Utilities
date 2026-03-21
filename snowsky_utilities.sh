#!/bin/bash

while true; do
	clear
	
	echo "Currently in $(pwd)"
	echo "Welcome to FIIO Bash Utilities, choose your option!"
	echo "1) Sequential copy"
	echo "2) Audiobook Splitter"
	echo "3) Quit"
	read -p "Your choice: " choice
       
	clear
	case "${choice}" in
		1) 
			(	
				echo "Running Sequential copy"
				cd ~/Music
				echo "Currently in $(pwd)"
				sleep 3
			)
			;;
		2)
			echo "Running AB Splitter"
			;;
		3)
			echo "Goodbye :^)"
			break
			;;
		*)
			echo "Invalid option, hit RETURN to retry."
			read
			;;
	esac
done
