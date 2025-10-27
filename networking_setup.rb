# Chef recipe for networking setup
#
# This recipe installs and configures networking tools and services

# Install networking packages
%w[net-tools iproute2 tcpdump nmap wireshark iptables-persistent bridge-utils openvswitch-switch].each do |net_pkg|
  package net_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Install network monitoring tools
%w[iftop nethogs bmon mtr traceroute].each do |monitor_pkg|
  package monitor_pkg do
    action :install
  end
end

# Configure network interfaces
template '/etc/network/interfaces' do
  source 'interfaces.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    primary_interface: 'eth0',
    dhcp_enabled: true,
    additional_interfaces: ['eth1']
  )
  action :create
  only_if { platform?('ubuntu', 'debian') }
end

# Configure iptables firewall rules
template '/etc/iptables/rules.v4' do
  source 'iptables_rules.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    allowed_ports: [22, 80, 443],
    allowed_sources: ['10.0.0.0/8', '192.168.0.0/16']
  )
  action :create
end

# Configure network time synchronization
package 'ntp' do
  action :install
end

template '/etc/ntp.conf' do
  source 'ntp.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    servers: ['0.pool.ntp.org', '1.pool.ntp.org', '2.pool.ntp.org']
  )
  action :create
  notifies :restart, 'service[ntp]', :immediately
end

service 'ntp' do
  action [:enable, :start]
end

# Configure DNS settings
template '/etc/resolv.conf' do
  source 'resolv.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    nameservers: ['8.8.8.8', '8.8.4.4', '1.1.1.1']
  )
  action :create
end

# Set up network bonding if required
execute 'setup_network_bonding' do
  command <<-EOH
    modprobe bonding
    echo "bonding" >> /etc/modules
  EOH
  not_if 'grep -q bonding /etc/modules'
  action :run
end

# Install and configure VPN tools if needed
package 'openvpn' do
  action :install
end

directory '/etc/openvpn' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

# Configure SSH to use specific network interface if needed
template '/etc/ssh/sshd_config' do
  source 'sshd_config_network.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    listen_address: '0.0.0.0'
  )
  action :create
  notifies :restart, 'service[ssh]', :immediately
end

# Install network debugging tools
%w[netcat socat telnet dig bind9utils].each do |debug_pkg|
  package debug_pkg do
    action :install
  end
end

# Create network configuration backup script
template '/opt/network/backup_network_config.sh' do
  source 'backup_network_config.sh.erb'
  owner 'root'
  group 'root'
  mode '0755'
  variables(
    backup_dir: '/opt/network/backups'
  )
  action :create
end

directory '/opt/network/backups' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end