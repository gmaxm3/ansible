#!/bin/sh

/opt/atlassian/confluence/bin/stop-confluence.sh
/bin/sleep 15
/opt/atlassian/confluence/bin/start-confluence.sh
