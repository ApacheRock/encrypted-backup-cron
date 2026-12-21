 #!/usr/bin/env

 set -euo pipefail

 BACKUP_DIR="$HOME/projects/encrypted-backup-cron/backups"
 SOURCE_DIR="$HOME/monitoring_stack"
 PASS_FILE="$HOME/.backup_pass"
 DATE=$(date +%Y-%m-%d_%H-%M-%S)
 ARCHIVE="$BACKUP_DIR/mon_backup_$DATE.tar.gz.enc"

 tar -czf - -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" | \
   openssl enc -aes-256-cbc -salt -pbkdf2 -pass file:"$PASS_FILE" -out "$ARCHIVE"

 echo "Encrypted backup created: $ARCHIVE"

 trap 'curl -s -d "Backup FAILED on $(hostname)!" ntfy.sh/roman_noc_drill_2027 > /dev/null ' ERR
