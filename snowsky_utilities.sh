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

audiobook_splitter () {
	selected_audiobook=$(find ~ -type f | fzf --prompt "Select target: " "${fzf_args[@]}")

	if [[ -z "${selected_audiobook[*]}" ]]; then 
		echo "Choices are empty, exiting..."
		return	
	fi
	echo "Selected file to be split: ${selected_audiobook}"
	while true; do
    		read -rp "Choose segment length in seconds (Default=600, q to go back): " segment_length
    
    		if [[ ${segment_length} == "q" || ${segment_length} == "Q" ]]; then
        		echo "Quitting..."
        		return
    		fi

    		segment_length=${segment_length:-600}
    
    		if [[ ${segment_length} =~ ^[0-9]+$ ]]; then
        		break
    		else
        		echo "Not a number, retry..."
    		fi
	done
	file_prefix="$(echo "${selected_audiobook}" | awk -F "." '{print $2}')"
	echo "${file_prefix}"	
	ffmpeg -i "${selected_audiobook}" -f segment -segment_time "${segment_length}" -c copy "Part_%03d.${file_prefix}" 2> /dev/null || echo "Failed to split, is it an audio file?"
}

while true; do
	clear
	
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
		2)	(
				echo "Running AB Splitter."
				audiobook_splitter
				echo "Done, hit RETURN to go back to selection screen. "
				read -r
			)
			;;
		3)
			echo "Goodbye :)"
			break
			;;
		*)
			echo "Invalid option, hit RETURN to retry."
			read -r
			;;
	esac
done
