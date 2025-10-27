# Chef recipe for setting up a development environment
#
# This recipe installs packages commonly needed for development

# Install development tools
%w[gcc g++ make git docker.io docker-compose docker-buildx-plugin].each do |dev_pkg|
  package dev_pkg do
    action :install
  end
end

# Install IDE/editor related packages
%w[vim nano emacs].each do |editor_pkg|
  package editor_pkg do
    action :install
  end
end

# Install version control tools
package 'git' do
  action :install
end

package 'git-lfs' do
  action :install
end

# Install development libraries
%w[libssl-dev libffi-dev python3-dev].each do |lib_pkg|
  package lib_pkg do
    action :install
  end
end

# Create development directory structure
[
  '/home/vagrant/dev',
  '/home/vagrant/dev/projects',
  '/home/vagrant/dev/tools',
  '/home/vagrant/dev/configs'
].each do |dir_path|
  directory dir_path do
    owner 'vagrant'
    group 'vagrant'
    mode '0755'
    action :create
    recursive true
    not_if { File.exist?(dir_path) }
  end
end

# Install Docker if not already installed
package 'docker.io' do
  action :install
  notifies :start, 'service[docker]', :immediately
end

# Start and enable Docker service
service 'docker' do
  action [:enable, :start]
end

# Add user to docker group
group 'docker' do
  action :modify
  members 'vagrant'
  append true
end

# Install some common development tools via package managers
execute 'install_pip' do
  command 'curl https://bootstrap.pypa.io/get-pip.py | python3'
  not_if 'which pip3'
  creates '/usr/local/bin/pip3'
end