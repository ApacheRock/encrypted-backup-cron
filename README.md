# Encrypted Backup Cron
Automated backup script for 'monitoring_stack' with AES-256 encryption, 7-day retention, and 'ntfy.sh' alerting

## Restore Runbook
''' bash
openssl enc -d -aes-256-cbc -pbkdf2 -pass file:~/.backup_pass -in backups/<file>.tar.gz.enc | tar -xz
'''
