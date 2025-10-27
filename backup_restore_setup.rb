# Chef recipe for backup and restore setup
#
# This recipe installs and configures backup and restore tools

# Install backup and archiving tools
%w[rsync duplicity restic borgbackup tar gzip bzip2 zip unzip lftp ncftp].each do |backup_pkg|
  package backup_pkg do
    action :install
  end
end

# Install cloud backup tools
%w[s3cmd awscli rclone].each do |cloud_pkg|
  package cloud_pkg do
    action :install
  end
end

# Create backup directories
[
  '/opt/backup',
  '/opt/backup/scripts',
  '/opt/backup/configs',
  '/opt/backup/logs',
  '/opt/backup/encrypted'
].each do |dir_path|
  directory dir_path do
    owner 'root'
    group 'root'
    mode '0750'
    action :create
    recursive true
  end
end

# Create system backup script
template '/opt/backup/scripts/system_backup.sh' do
  source 'system_backup.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    backup_destination: '/opt/backup/system',
    include_paths: ['/etc', '/home', '/var/www'],
    exclude_paths: ['/proc', '/tmp', '/mnt', '/dev', '/sys']
  )
  action :create
end

# Create database backup script
template '/opt/backup/scripts/database_backup.sh' do
  source 'database_backup.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    db_host: 'localhost',
    db_user: 'backup_user',
    db_password: 'secure_password',
    backup_destination: '/opt/backup/databases'
  )
  action :create
end

# Create backup configuration file
template '/opt/backup/configs/backup.conf' do
  source 'backup.conf.erb'
  owner 'root'
  group 'root'
  mode '0640'
  variables(
    schedule: '0 2 * * *',  # Daily at 2 AM
    retention_days: 30,
    compression: 'gzip',
    encryption: true
  )
  action :create
end

# Configure log rotation for backup logs
template '/etc/logrotate.d/backup-logs' do
  source 'backup-logs.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    log_path: '/opt/backup/logs/*.log',
    rotate_count: 12,
    compress: true
  )
  action :create
end

# Install and configure backup monitoring
package 'mailutils' do
  action :install
end

template '/opt/backup/scripts/backup_notification.sh' do
  source 'backup_notification.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    admin_email: 'admin@example.com',
    smtp_server: 'localhost'
  )
  action :create
end

# Create backup verification script
template '/opt/backup/scripts/verify_backup.sh' do
  source 'verify_backup.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    backup_location: '/opt/backup',
    verification_log: '/opt/backup/logs/verification.log'
  )
  action :create
end

# Schedule backup jobs via cron
cron 'daily_system_backup' do
  minute '0'
  hour '2'
  command '/opt/backup/scripts/system_backup.sh >> /opt/backup/logs/backup.log 2>&1'
  user 'root'
  action :create
end

cron 'weekly_database_backup' do
  minute '0'
  hour '3'
  day '*'
  month '*'
  weekday '0'
  command '/opt/backup/scripts/database_backup.sh >> /opt/backup/logs/db_backup.log 2>&1'
  user 'root'
  action :create
end

# Install encryption tools for secure backups
%w[gpg encfs].each do |encrypt_pkg|
  package encrypt_pkg do
    action :install
  end
end

# Create encryption configuration
template '/opt/backup/configs/gpg.conf' do
  source 'gpg.conf.erb'
  owner 'root'
  group 'root'
  mode '0600'
  variables(
    cipher_algorithm: 'AES256',
    compression_algorithm: 'ZIP'
  )
  action :create
end