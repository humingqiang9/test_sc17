# Chef recipe for setting up a web application environment
#
# This recipe installs packages required for a typical web application

# Install database packages
case node['platform_family']
when 'debian'
  %w[mysql-server postgresql postgresql-contrib].each do |db_pkg|
    package db_pkg do
      action :install
    end
  end
when 'rhel'
  %w[mysql-server postgresql-server].each do |db_pkg|
    package db_pkg do
      action :install
    end
  end
end

# Install web server
package 'apache2' do
  action :install
  only_if { platform?('ubuntu', 'debian') }
end

package 'httpd' do
  action :install
  only_if { platform?('centos', 'redhat', 'fedora') }
end

# Install application runtime
package 'nodejs' do
  action :install
end

package 'npm' do
  action :install
end

# Create application directory
directory '/var/www/myapp' do
  owner 'www-data'
  group 'www-data'
  mode '0755'
  action :create
  recursive true
end

# Configure application
template '/var/www/myapp/.env' do
  source 'app.env.erb'
  owner 'www-data'
  group 'www-data'
  mode '0644'
  variables(
    database_host: 'localhost',
    database_port: '5432'
  )
  action :create
end