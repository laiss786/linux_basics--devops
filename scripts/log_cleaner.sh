LOG_DIR="/devops_lab/test_folder"
DAYS=7
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$LOG_DIR"

find "$LOG_DIR" -type f -name "*.log" -mtime +$DAYS -exec rm -f {} \;
echo "old logs deleted from &LOG_DIR(older than $DAYS days) on ${DATE}" >>/devops-lab/logs/total_sys.log 
echo "old logs deleted from &LOG_DIR(older than $DAYS days) on ${DATE}"
