#!/bin/bash

system() {

CRITICAL="0"
WARNING="0"
HEALTHY="0"

for SERVER in youtube google tiktok
do
read -p "Enter DISK: " DISK

echo ""
if [ "$DISK" -ge "$1" ]; then
CRITICAL=$((CRITICAL+1))
echo "at $(date), $SERVER is critically in danger!!" >> ~/final_report.txt

elif [ "$DISK" -ge "$2" ] && [ "$DISK" -le "$3" ]; then
WARNING=$((WARNING+1))
echo "at $(date), WARNING $SERVER disk is about to be full" >> ~/final_report.txt

elif [ "$DISK" -lt "$4" ]; then
HEALTHY=$((HEALTHY+1))
echo "at $(date), $SERVER is HEALTHY!!" >> ~/final_report.txt

fi
done
echo ""
}

system 90 "$2" "$3" "$4"

report() {
echo ""
echo "There are/is $CRITICAL critical disk server/servers, $WARNING warning disk server/servers and $HEALTHY healthy disk server/servers" >> ~/final_report.txt
echo ""
}

report
