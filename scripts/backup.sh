
SOURCE=/devops-lab
DEST=/devops-lab/backups
DATE=$(date +%Y-%m-%d_%H-%M-%S)
tar -czf $DEST/backups_$DATE.tar.gz $SOURCE
echo "backup completed : $DEST/backups_$DATE.tar.gz"
