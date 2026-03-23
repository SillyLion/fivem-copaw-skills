# FiveM Backup and Restore

Backup and restore FiveM server data including database and resources.

## Description

This skill manages comprehensive backup and restore operations for FiveM servers, including database dumps, resource files, and configuration backups with automated scheduling.

## Department Assignment

- **Department**: 尚书省 (Shangshu - Execution Department)
- **Ministry**: 工部 (Works Ministry)
- **Recommended Agent**: works_minister

## Parameters

- `action` (required): Action type - "backup", "restore", "schedule", or "verify"
- `backup_type` (optional): Type - "full", "database_only", "resources_only", or "config_only". Default: "full"
- `backup_path` (required): Backup storage path

## Instructions

When performing backup/restore operations:

1. **Plan Backup Strategy**
   - Determine backup frequency
   - Choose backup type
   - Set retention policy
   - Configure storage location

2. **Execute Backup**
   - Stop server if needed
   - Dump database
   - Archive resource files
   - Copy configuration files
   - Verify backup integrity

3. **Store Securely**
   - Compress backups
   - Encrypt sensitive data
   - Upload to remote storage
   - Document backup details

4. **Test Restore**
   - Regularly test restore process
   - Verify data integrity
   - Document restore procedures

## Backup Strategy

### Full Backup
**Frequency**: Weekly
**Includes**:
- Complete database dump
- All resource files
- Configuration files
- Server logs (optional)

**Retention**: Keep last 4 weeks

### Incremental Backup
**Frequency**: Daily
**Includes**:
- Database changes
- Modified resources
- Config changes

**Retention**: Keep last 7 days

### Critical Backup
**Frequency**: Hourly
**Includes**:
- Critical database tables (users, vehicles, inventory)
- Player data

**Retention**: Keep last 24 hours

## Backup Commands

### MySQL Dump
```bash
# Full database backup
mysqldump -u username -p password database_name > backup_$(date +%Y%m%d_%H%M%S).sql

# Compressed backup
mysqldump -u username -p password database_name | gzip > backup_$(date +%Y%m%d_%H%M%S).sql.gz

# Specific tables only
mysqldump -u username -p password database_name users owned_vehicles > critical_backup.sql
```

### Resource Backup
```bash
# Tar archive
tar -czf resources_backup_$(date +%Y%m%d).tar.gz resources/

# Rsync (incremental)
rsync -avz --delete resources/ /backup/resources/
```

### Full Server Backup
```bash
# Complete backup script
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/backup/$DATE"

mkdir -p $BACKUP_DIR

# Database
mysqldump -u user -p pass database | gzip > $BACKUP_DIR/database.sql.gz

# Resources
tar -czf $BACKUP_DIR/resources.tar.gz resources/

# Config
cp server.cfg $BACKUP_DIR/
cp -r txData/ $BACKUP_DIR/

echo "Backup completed: $BACKUP_DIR"
```

## Restore Workflow

1. **Stop Server**
```bash
# Stop FiveM server
pkill FXServer
```

2. **Verify Backup**
```bash
# Check backup integrity
gunzip -t backup.sql.gz
tar -tzf resources.tar.gz > /dev/null
```

3. **Restore Database**
```bash
# Restore from backup
gunzip < backup.sql.gz | mysql -u user -p pass database

# Or uncompressed
mysql -u user -p pass database < backup.sql
```

4. **Restore Resources**
```bash
# Extract resources
tar -xzf resources.tar.gz -C /path/to/server/
```

5. **Restore Configuration**
```bash
# Copy config files
cp backup/server.cfg /path/to/server/
```

6. **Verify and Start**
```bash
# Check file permissions
chmod -R 755 resources/

# Start server
./run.sh
```

## Critical Tables

Priority tables for frequent backups:
- `users` - Player accounts
- `owned_vehicles` - Vehicle ownership
- `player_inventory` - Player items
- `player_accounts` - Bank accounts
- `jobs` - Job data
- `properties` - Property ownership

## Automation

### Cron Examples

```bash
# Daily full backup at 3 AM
0 3 * * * /path/to/backup_script.sh

# Hourly database backup
0 * * * * /path/to/db_backup.sh

# Weekly full backup on Sunday at 2 AM
0 2 * * 0 /path/to/full_backup.sh
```

### Backup Script Template

```bash
#!/bin/bash
# FiveM Backup Script

# Configuration
DB_USER="username"
DB_PASS="password"
DB_NAME="database"
BACKUP_DIR="/backup"
RETENTION_DAYS=7

# Create backup directory
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_PATH="$BACKUP_DIR/$DATE"
mkdir -p $BACKUP_PATH

# Database backup
echo "Backing up database..."
mysqldump -u $DB_USER -p$DB_PASS $DB_NAME | gzip > $BACKUP_PATH/database.sql.gz

# Resources backup
echo "Backing up resources..."
tar -czf $BACKUP_PATH/resources.tar.gz resources/

# Config backup
echo "Backing up configuration..."
cp server.cfg $BACKUP_PATH/

# Cleanup old backups
echo "Cleaning up old backups..."
find $BACKUP_DIR -type d -mtime +$RETENTION_DAYS -exec rm -rf {} +

echo "Backup completed: $BACKUP_PATH"
```

## Best Practices

1. **3-2-1 Rule**
   - 3 copies of data
   - 2 different media types
   - 1 offsite backup

2. **Test Restores**
   - Monthly restore tests
   - Document procedures
   - Train staff

3. **Encrypt Backups**
   - Encrypt sensitive data
   - Secure backup storage
   - Protect credentials

4. **Monitor Backups**
   - Automated alerts
   - Verify completion
   - Check integrity

5. **Document Everything**
   - Backup schedules
   - Restore procedures
   - Contact information

## Example Usage

```
User: "Backup my FiveM server"

Agent Response:
💾 FiveM Server Backup

🔍 Analyzing server...
- Database: essentialmode (2.3GB)
- Resources: 156 resources (4.1GB)
- Config files: server.cfg, txData/

📦 Creating Full Backup...

✅ Database backed up (compressed: 450MB)
✅ Resources archived (compressed: 1.2GB)
✅ Configuration saved

📊 Backup Summary:
- Location: /backup/20260307_143022/
- Total Size: 1.65GB (compressed)
- Duration: 3m 45s
- Status: ✅ Success

💾 Backup Contents:
- database.sql.gz (450MB)
- resources.tar.gz (1.2GB)
- server.cfg (15KB)
- txData/ (5MB)

🔐 Backup verified and ready for restore

📅 Next scheduled backup: Tomorrow 03:00 AM

Would you like to:
1. Test restore process
2. Upload to remote storage
3. Schedule automated backups
```

## Related Skills

- database_optimizer - Optimize before backup
- config_manager - Backup configuration
- server_start - Restart after restore

## Tags

backup, restore, database, disaster-recovery, fivem, 尚书省, 工部
