# Chef recipe to install multiple packages
%w[git wget curl htop].each do |pkg|
  package pkg do
    action :install
  end
end

# Install a specific package with version
package 'nginx' do
  version '1.18.0'
  action :install
  notifies :restart, 'service[nginx]', :immediately
end

# Manage a service
service 'nginx' do
  action [:enable, :start]
  supports :status => true, :restart => true, :reload => true
end