# {{ ansible_managed }}
#!/bin/sh

case "$1" in
    get_metrics)
        curl -s http://localhost:8086/metrics ;;
    healthcheck)
        curl -s http://localhost:8086/health ;;
    *)
        echo "Usage: $0 <command>"
        echo "  Commands:"
        echo "    get_metrics"
        echo "    healthcheck"
esac
