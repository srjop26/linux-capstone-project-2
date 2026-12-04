#!/bin/bash

# Nginx Service Management Script

ACTION=$1

if [ -z "$ACTION" ]; then
    echo "Usage: $0 {start|stop|restart|status}"
    exit 1
fi

case $ACTION in
    start)
        echo "Starting Nginx..."
        systemctl start nginx
        if systemctl is-active --quiet nginx; then
            echo " Nginx started successfully"
        else
            echo " Failed to start Nginx"
        fi
        ;;
    stop)
        echo "Stopping Nginx..."
        if systemctl stop nginx; then
            echo " Nginx stopped"
        else
            echo " Failed to stop Nginx"
        fi
        ;;
    restart)
        echo "Restarting Nginx..."
        systemctl restart nginx
        if systemctl is-active --quiet nginx; then
            echo " Nginx restarted successfully"
        else
            echo " Failed to restart Nginx"
        fi
        ;;
    status)
        systemctl status nginx --no-pager
        ;;
    *)
        echo " Invalid action: $ACTION"
        echo "Usage: $0 {start|stop|restart|status}"
        exit 1
        ;;
esac
