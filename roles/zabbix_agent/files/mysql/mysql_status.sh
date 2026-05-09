#!/bin/sh

export HOME=/etc/zabbix

mysql -BNe "show global status like '$1'"|cut -f 2
