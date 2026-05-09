# {{ ansible_managed }}
#!/bin/sh

export HOME=/etc/zabbix

case "$1" in
    delay)
        mysql -e "show replica status\G"|awk '$1=="Seconds_Behind_Source:" {print $2}' ;;
    status)
        mysql -e "show replica status\G"|awk '$1=="Replica_IO_Running:" {io=$2}
                                            $1=="Replica_SQL_Running:" {sql=$2}
                                            END { printf "Slave IO: %s, Slave SQL: %s\n",io,sql }' ;;
    retrieved_gtid)
        mysql -B -e 'show replica status\G' | sed -n '/Retrieved_Gtid_Set/,/Executed_Gtid_Set/p' | grep -v 'Executed_Gtid_Set' | sed 'N;s/\n//' | awk '/Retrieved_Gtid_Set/ { print $NF }'
    ;;
    *)
        echo "Usage: $0 <command>"
        echo "  Commands:"
        echo "    delay"
        echo "    status"
        echo "    retrieved_gtid"
esac
