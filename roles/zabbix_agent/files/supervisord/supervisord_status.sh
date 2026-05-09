#!/bin/bash
SUPERCONF=/etc/supervisor/supervisord.conf
SUPERVISOR_USER=$(awk -F" *= *" '/^username/ {print $2}' $SUPERCONF)
SUPERVISOR_PASS=$(awk -F" *= *" '/^password/ {print $2}' $SUPERCONF)
URL=$(awk -F" *= *" '/^port/ {print $2}' $SUPERCONF)

notRun=$(/usr/bin/supervisorctl -u $SUPERVISOR_USER -p $SUPERVISOR_PASS -s http://$URL status | grep FATAL | cut -d ':' -f1 | uniq)
runCount=$(/usr/bin/supervisorctl -u $SUPERVISOR_USER -p $SUPERVISOR_PASS -s http://$URL status | grep RUNNING | wc -l)
notRunCount=$(echo $notRun | wc -w)

case $1 in
  "count")
    echo ${notRunCount}
    ;;
  "run_count")
    echo ${runCount}
    ;;
  *)
    for word in $notRun; do
        notRunShort=$notRunShort" "$word;
        if [ $(echo $notRunShort | wc -c) -ge 75 ]; then break; fi
    done
    notRunShortCount=$(echo $notRunShort | wc -w)
    ((notRunMore = $notRunCount - $notRunShortCount))
    if [ $notRunMore -gt 0 ]; then
        echo $notRunShort | sed 's/ /\n/g';
        echo "and $notRunMore more";
    else
        echo $notRunShort;
    fi
    ;;
esac