# Chef recipe for container environment setup
#
# This recipe installs and configures containerization tools

# Install container runtime and tools
%w[docker.io docker-compose podman containerd].each do |container_pkg|
  package container_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Install Kubernetes components if needed
%w[kubeadm kubelet kubectl].each do |k8s_pkg|
  package k8s_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Start and enable container services
service 'docker' do
  action [:enable, :start]
  supports :status => true, :restart => true
end

service 'containerd' do
  action [:enable, :start]
  supports :status => true, :restart => true
end

# Configure Docker daemon
template '/etc/docker/daemon.json' do
  source 'daemon.json.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    log_driver: 'json-file',
    log_opts: {
      'max-size': '10m',
      'max-file': '3'
    },
    storage_driver: 'overlay2'
  )
  action :create
  notifies :restart, 'service[docker]', :immediately
end

# Add user to docker group
group 'docker' do
  action :modify
  members 'vagrant'
  append true
end

# Create directories for container volumes
[
  '/opt/containers',
  '/opt/containers/volumes',
  '/opt/containers/configs',
  '/opt/containers/logs'
].each do |dir_path|
  directory dir_path do
    owner 'root'
    group 'root'
    mode '0755'
    action :create
    recursive true
  end
end

# Install container management tools
%w[crio-tools podman-docker].each do |tool_pkg|
  package tool_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Configure Kubernetes if installed
template '/etc/kubernetes/admin.conf' do
  source 'admin.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
  only_if { ::File.exist?('/usr/bin/kubeadm') }
end

# Set up container registry configuration
directory '/etc/containers' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end

template '/etc/containers/registries.conf' do
  source 'registries.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    registries: ['docker.io', 'quay.io', 'gcr.io']
  )
  action :create
end

# Install container security tools
%w[clamav rkhunter aide].each do |security_pkg|
  package security_pkg do
    action :install
  end
end

# Create sample container deployment script
template '/opt/containers/deploy_container.sh' do
  source 'deploy_container.sh.erb'
  owner 'root'
  group 'root'
  mode '0755'
  variables(
    image_name: 'nginx:latest',
    container_name: 'web-container',
    port_mapping: '80:80'
  )
  action :create
end