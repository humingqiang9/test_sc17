# Chef recipe for file server setup
#
# This recipe installs and configures file sharing services

# Install file server packages
%w[samba nfs-kernel-server nfs-common vsftpd proftpd openssh-server sshfs].each do |file_pkg|
  package file_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Install additional file sharing tools
%w[rsync lftp filezilla sshfs cifs-utils].each do |tool_pkg|
  package tool_pkg do
    action :install
  end
end

# Configure Samba server
template '/etc/samba/smb.conf' do
  source 'smb.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    workgroup: 'WORKGROUP',
    server_string: 'File Server',
    security: 'user',
    map_to_guest: 'Bad User',
    dns_proxy: 'no',
    shares: {
      'public' => {
        'path' => '/srv/samba/public',
        'browseable' => 'yes',
        'writable' => 'yes',
        'guest_ok' => 'yes',
        'read_only' => 'no'
      },
      'private' => {
        'path' => '/srv/samba/private',
        'browseable' => 'yes',
        'writable' => 'yes',
        'guest_ok' => 'no',
        'valid_users' => 'sambauser'
      }
    }
  )
  action :create
  notifies :restart, 'service[smbd]', :immediately
  notifies :restart, 'service[nmbd]', :immediately
end

# Configure NFS server
template '/etc/exports' do
  source 'exports.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    exports: {
      '/srv/nfs/public' => ['*(rw,sync,no_root_squash,no_subtree_check)'],
      '/srv/nfs/secure' => ['192.168.1.0/24(rw,sync,root_squash,no_subtree_check)']
    }
  )
  action :create
end

# Configure FTP server
template '/etc/vsftpd.conf' do
  source 'vsftpd.conf.erb'
  owner 'root'
  group 'root'
  mode '0600'
  variables(
    anonymous_enable: 'NO',
    local_enable: 'YES',
    write_enable: 'YES',
    local_umask: '022',
    dirmessage_enable: 'YES',
    use_localtime: 'YES',
    xferlog_enable: 'YES',
    connect_from_port_20: 'YES',
    chroot_local_user: 'YES',
    allow_writeable_chroot: 'YES'
  )
  action :create
  notifies :restart, 'service[vsftpd]', :immediately
end

# Create file server directories
[
  '/srv/samba',
  '/srv/samba/public',
  '/srv/samba/private',
  '/srv/nfs',
  '/srv/nfs/public',
  '/srv/nfs/secure',
  '/var/ftp',
  '/var/ftp/pub'
].each do |dir_path|
  directory dir_path do
    owner 'root'
    group 'root'
    mode '0755'
    action :create
    recursive true
  end
end

# Create Samba user
group 'sambashare' do
  action :create
end

execute 'create_samba_user' do
  command 'echo -e "sambapass\nsambapass" | smbpasswd -a -s sambauser'
  user 'root'
  not_if 'getent passwd sambauser'
  action :run
end

# Add user to sambashare group
group 'sambashare' do
  action :modify
  members 'sambauser'
  append true
end

# Configure firewall for file services
execute 'configure_firewall_for_file_services' do
  command <<-EOH
    ufw allow 21/tcp
    ufw allow 20/tcp
    ufw allow 137:138/udp
    ufw allow 139/tcp
    ufw allow 445/tcp
    ufw allow 2049/tcp
  EOH
  only_if { platform?('ubuntu', 'debian') }
end

# Enable and start file services
%w[smbd nmbd nfs-server vsftpd].each do |svc|
  service svc do
    action [:enable, :start]
    supports :status => true, :restart => true
  end
end

# Create file server monitoring script
template '/opt/fileserver/monitor_fileserver.sh' do
  source 'monitor_fileserver.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    log_file: '/var/log/fileserver_monitor.log',
    alert_email: 'admin@example.com'
  )
  action :create
end

# Create file server backup script
template '/opt/fileserver/backup_fileserver.sh' do
  source 'backup_fileserver.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    source_dirs: ['/srv/samba', '/srv/nfs'],
    backup_dest: '/backup/fileserver'
  )
  action :create
end

directory '/opt/fileserver' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end