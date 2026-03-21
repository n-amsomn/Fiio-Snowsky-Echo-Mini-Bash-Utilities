#!/bin/bash

sequential_copy () {
	fzf_args=(
        	--header="| TAB: multiselect | RETURN: confirm"
        	--reverse
        	--multi
        	--pointer="▶"
        	--marker="✓"
        	--border="rounded"
        	--wrap
	)

	mapfile -t sources < <(find ~ /run/media/"$USER" | fzf --prompt "Select source/s: " "${fzf_args[@]}")
	mapfile -t destination < <(find ~ /run/media/"$USER" | fzf  --prompt "Select destination: " "${fzf_args[@]}") 

	if [[ -z "${sources[*]}" || -z "${destination[*]}" ]]; then 
		echo "Choices are empty, exiting..."
		return	
	fi
		echo "Copying" "${sources[@]}" "to" "${destination[@]}"
		rsync -ah --info=progress2 "${sources[@]}" "${destination[@]}"
}

while true; do
	clear
	
	echo "Currently in $(pwd)"
	echo "Welcome to FIIO Bash Utilities, choose your option!"
	echo "1) Sequential copy"
	echo "2) Audiobook Splitter"
	echo "3) Quit"
	read -rp "Your choice: " choice
       
	clear
	case "${choice}" in
		1) 
			(	
				echo "Sequential copy mode."
				sequential_copy
				echo "Done, hit RETURN to go back to selection screen. "
				read -r
			)
			;;
		2)
			echo "Running AB Splitter"
			echo "Done, hit RETURN to go back to selection screen. "
			read -r
			;;
		3)
			echo "Goodbye :^)"
			break
			;;
		*)
			echo "Invalid option, hit RETURN to retry."
			read -r
			;;
	esac
done
