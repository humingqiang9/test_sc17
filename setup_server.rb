# Chef recipe for comprehensive server setup
#
# This recipe installs and configures common server packages

# Update package list
execute 'apt-get update' do
  command 'apt-get update'
  action :run
  only_if { platform?('ubuntu', 'debian') }
end

# Install essential packages
%w[build-essential fail2ban ufw python3 python3-pip].each do |pkg|
  package pkg do
    action :install
  end
end

# Configure firewall
execute 'enable-ufw' do
  command 'ufw --force enable'
  not_if 'ufw status | grep -q "Status: active"'
  only_if { platform?('ubuntu', 'debian') }
end

# Open SSH port
execute 'allow-ssh' do
  command 'ufw allow ssh'
  only_if { platform?('ubuntu', 'debian') }
end

# Create a user
user 'chefuser' do
  comment 'Chef User'
  home '/home/chefuser'
  shell '/bin/bash'
  password '$1$hashed$passwd'
  action :create
end

# Add user to sudo group
group 'sudo' do
  members 'chefuser'
  append true
  action :modify
end