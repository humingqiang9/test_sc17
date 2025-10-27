# Chef recipe for system security hardening
#
# This recipe implements various security measures

# Install security packages
%w[aide auditd rkhunter chkrootkit logwatch].each do |security_pkg|
  package security_pkg do
    action :install
  end
end

# Configure auditd rules
template '/etc/audit/rules.d/audit.rules' do
  source 'audit.rules.erb'
  owner 'root'
  group 'root'
  mode '0640'
  action :create
  notifies :restart, 'service[auditd]', :immediately
end

# Configure system limits
template '/etc/security/limits.conf' do
  source 'limits.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    max_processes: 100,
    max_open_files: 1024
  )
  action :create
end

# Configure SSH security
template '/etc/ssh/sshd_config' do
  source 'sshd_config.erb'
  owner 'root'
  group 'root'
  mode '0600'
  variables(
    port: 2222,
    permit_root_login: 'no',
    password_authentication: 'no',
    max_auth_tries: 3
  )
  action :create
  notifies :restart, 'service[ssh]', :immediately
end

# Disable unused filesystems
execute 'disable_filesystems' do
  command <<-EOH
    echo "install cramfs /bin/true" >> /etc/modprobe.d/CIS.conf
    echo "install freevxfs /bin/true" >> /etc/modprobe.d/CIS.conf
    echo "install jffs2 /bin/true" >> /etc/modprobe.d/CIS.conf
    echo "install hfs /bin/true" >> /etc/modprobe.d/CIS.conf
    echo "install hfsplus /bin/true" >> /etc/modprobe.d/CIS.conf
    echo "install squashfs /bin/true" >> /etc/modprobe.d/CIS.conf
    echo "install udf /bin/true" >> /etc/modprobe.d/CIS.conf
  EOH
  not_if 'grep -q "cramfs /bin/true" /etc/modprobe.d/CIS.conf'
end

# Set up logwatch configuration
directory '/etc/cron.daily' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

template '/etc/cron.daily/00logwatch' do
  source 'logwatch.cron.erb'
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

# Configure automatic security updates
package 'unattended-upgrades' do
  action :install
end

template '/etc/apt/apt.conf.d/50unattended-upgrades' do
  source '50unattended-upgrades.erb'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end