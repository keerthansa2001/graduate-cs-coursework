#! /bin/bash
# Keerthan Suresh
# proj01
# Assigned Sept 04
# Due date Sept 11
# Fry

red=$(tput setaf 1)
green=$(tput setaf 2)
cyan=$(tput setaf 6)
normal=$(tput sgr0)

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 filename index"
    exit 1
fi


filename=$1
index=$2


if [ ! -f "$filename" ]; then         # First check (file existance)
    echo "${red}This file does not exist!${normal}" 
    exit 1
fi


if ! [[ "$index" =~ ^[0-9]+$ ]] || [ "$index" -le 0 ]; then          
    echo "${red}Invalid index. Please, enter valid index.${normal}"
    exit 1
fi


reference=$(sed -n "$((index+1))p" "$filename")

if [ -z "$reference" ]; then                #checking for the index in sampleInputfile 
    echo "${red}Index out of range.${normal}"
    exit 1
fi

ref_name=$(echo "$reference" | cut -d',' -f1) #extracting data from sampleInputfile
x2=$(echo "$reference" | cut -d',' -f2)
y2=$(echo "$reference" | cut -d',' -f3)
z2=$(echo "$reference" | cut -d',' -f4)

min_dist=999999999999
min_name=""

{
	read                                     # skipping first (name,locx ...)
    while read -r line; do
        name=$(echo "$line" | cut -d',' -f1)
        x1=$(echo "$line" | cut -d',' -f2)
        y1=$(echo "$line" | cut -d',' -f3)
        z1=$(echo "$line" | cut -d',' -f4)

        if [ "$name" = "$ref_name" ]; then          #skipping the index input
            continue
        fi

        ds=$(echo "scale=10; ($x1 - $x2)^2 + ($y1 - $y2)^2 + ($z1 - $z2)^2" | bc)
        dist=$(echo "scale=10; sqrt($ds)" | bc -l)

        if (( $(echo "$dist < $min_dist" | bc -l) )); then
            min_dist=$dist
            min_name=$name                          #updating the values with min dist and name
        fi
    done
} < "$filename"

if [ -n "$min_name" ]; then
    echo "${green}"	
    printf "%s %.1f\n" "$min_name" "$min_dist"
    echo "${normal}"
else
    echo "No person exists in the file."
    exit 1
fi
