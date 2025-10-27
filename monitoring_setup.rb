# Chef recipe for setting up monitoring tools
#
# This recipe installs and configures various monitoring solutions

# Install monitoring packages
%w[htop iotop nethogs sysstat netstat-nat].each do |monitor_pkg|
  package monitor_pkg do
    action :install
  end
end

# Install monitoring services
%w[prometheus-node-exporter grafana].each do |monitor_service|
  package monitor_service do
    action :install
    not_if { platform?('windows') }
  end
end

# Configure Prometheus node exporter
service 'prometheus-node-exporter' do
  action [:enable, :start]
  supports :status => true, :restart => true
end

# Install and configure collectd
package 'collectd' do
  action :install
end

# Configure collectd
template '/etc/collectd/collectd.conf' do
  source 'collectd.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    hostname: node['hostname'],
    interval: 10
  )
  action :create
  notifies :restart, 'service[collectd]', :delayed
end

service 'collectd' do
  action [:enable, :start]
end

# Install Nagios plugins if needed
package 'nagios-plugins' do
  action :install
  only_if { platform?('ubuntu', 'debian') }
end

# Create monitoring scripts directory
directory '/opt/monitoring' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

# Add custom monitoring script
cookbook_file '/opt/monitoring/disk_usage_monitor.sh' do
  source 'disk_usage_monitor.sh'
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

# Set up cron job for custom monitoring
cron 'run_disk_monitor' do
  minute '*/30'
  command '/opt/monitoring/disk_usage_monitor.sh'
  user 'root'
  action :create
end

# Install SNMP daemon for system monitoring
package 'snmpd' do
  action :install
end

template '/etc/snmp/snmpd.conf' do
  source 'snmpd.conf.erb'
  owner 'root'
  group 'root'
  mode '0600'
  variables(
    contact: 'admin@company.com',
    location: 'Data Center 1',
    community: 'public'
  )
  action :create
  notifies :restart, 'service[snmpd]', :immediately
end

service 'snmpd' do
  action [:enable, :start]
end