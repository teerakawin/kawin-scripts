#!/bin/bash

set -e

# find directory for this script i guess
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

while true; do
	echo "===== LFS Manual ====="
	echo "lfs manual for every lfs one like lfs, blfs, slfs..."
	echo "Make sure you have xdg-open command available as this script uses that"
	echo 
	echo "1. LFS Manual"
	echo "2. BLFS Manual"
	echo "3. MLFS Manual"
	echo "4. GLFS Manual"
	echo "5. SLFS Manual"
	echo "6. Help i don't understand??"
	echo "7. Exit"

	read -r choice || break

	case "$choice" in
		1)
			echo "Opening link..."
			xdg-open "https://lfs.phayoune.org/lfs/view/stable-systemd/"
			exit 0
			;;
		2)
			echo "Opening link..."
			xdg-open "https://lfs.phayoune.org/blfs/view/stable-systemd/"
			exit 0
			;;
		3)
			echo "Opening link..."
			xdg-open "https://lfs.phayoune.org/mlfs/view/stable/"
			exit 0
			;;
		4)
			echo "Opening link..."
			xdg-open "https://lfs.phayoune.org/glfs/view/stable/"
			exit 0
			;;
		5)
			echo "Opening link..."
			xdg-open "https://lfs.phayoune.org/slfs/view/stable/"
			exit 0
			;;
		6)
			echo "Opening manpage for lfs-manual..."
			
			manpage=""
			# for manpage prefix stuff
			for candidate in \
				"$script_dir/../share/man/man1/lfs-manual.1" \
				"$script_dir/lfs-manual.1" \
				"./lfs-manual.1"
			do
				if [ -f "$candidate" ]; then
					manpage="$candidate"
					break
				fi
			done

			if [ -n "$manpage" ]; then
				man "$manpage"
				exit 0
			else
				echo "uhh can't find my manpage? uhh fix my prefix i guess?"
				echo "also did you even make the manpage?"
				exit 1
			fi
			;;
		7)
			exit 0
			;;
		*)
			echo "what choice is that?"
			exit 1
			;;
	esac
done
