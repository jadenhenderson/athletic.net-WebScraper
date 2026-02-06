#!/usr/bin/bash
# format: ./script.sh <url> <name.txt>
# edit the sed -n -e '/2019 Season/' to the biggest year
lynx -dump "$1" | sed -n -e '/20[0-9][0-9] Season/,$p' | sed '/Jenison MS8th Grade/q' | awk '/].*\[/ {print $2 $3 $4}' | sed 's/\[[0-9][0-9]]PR//g' | awk -F ']' '{print $2}' > "/home/jaden/Desktop/Jupyter-Notebooks/Data/race-data/$2"
