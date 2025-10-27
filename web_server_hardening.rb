# Chef recipe for web server hardening
#
# This recipe installs and configures security measures for web servers

# Install web server packages
%w[apache2 nginx lighttpd].each do |web_pkg|
  package web_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Install security modules and tools
%w[mod_security2 mod_evasive libapache2-mod-security2 fail2ban].each do |sec_pkg|
  package sec_pkg do
    action :install
    only_if { platform?('ubuntu', 'debian') }
  end
end

# Install SSL/TLS tools
%w[ssl-cert letsencrypt certbot python3-certbot-apache python3-certbot-nginx].each do |ssl_pkg|
  package ssl_pkg do
    action :install
  end
end

# Configure Apache security settings
template '/etc/apache2/conf-available/security.conf' do
  source 'apache_security.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    server_tokens: 'Prod',
    server_signature: 'Off',
    trace_enable: 'Off',
    header_module_rules: [
      'Header always append X-Frame-Options SAMEORIGIN',
      'Header set X-Content-Type-Options nosniff',
      'Header set X-XSS-Protection "1; mode=block"'
    ]
  )
  action :create
  notifies :restart, 'service[apache2]', :immediately
end

# Enable Apache security modules
%w[security headers ssl rewrite].each do |mod|
  execute "a2enmod #{mod}" do
    command "a2enmod #{mod}"
    not_if "test -L /etc/apache2/mods-enabled/#{mod}.load"
    notifies :restart, 'service[apache2]', :immediately
  end
end

# Configure Nginx security settings
template '/etc/nginx/conf.d/security.conf' do
  source 'nginx_security.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    hide_version: true,
    security_headers: {
      'X-Frame-Options' => 'SAMEORIGIN',
      'X-Content-Type-Options' => 'nosniff',
      'X-XSS-Protection' => '1; mode=block',
      'Strict-Transport-Security' => 'max-age=31536000; includeSubDomains'
    }
  )
  action :create
  notifies :restart, 'service[nginx]', :immediately
end

# Configure fail2ban for web server protection
template '/etc/fail2ban/jail.local' do
  source 'jail.local.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    ssh_port: '22',
    apache_bans: {
      'port' => 'http,https',
      'filter' => 'apache-auth',
      'logpath' => '/var/log/apache2/error.log',
      'maxretry' => 3
    },
    nginx_bans: {
      'port' => 'http,https',
      'filter' => 'nginx-auth',
      'logpath' => '/var/log/nginx/error.log',
      'maxretry' => 3
    }
  )
  action :create
  notifies :restart, 'service[fail2ban]', :immediately
end

# Create SSL certificate directories
directory '/etc/ssl/private' do
  owner 'root'
  group 'ssl-cert'
  mode '0640'
  action :create
  recursive true
end

# Configure SSL/TLS settings for Apache
template '/etc/apache2/sites-available/default-ssl.conf' do
  source 'default-ssl.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    ssl_protocol: 'all -SSLv3 -TLSv1 -TLSv1.1',
    ssl_cipher_suite: 'ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384',
    ssl_hsts: 'max-age=31536000; includeSubDomains; preload'
  )
  action :create
end

# Enable SSL site for Apache
execute 'a2ensite default-ssl' do
  command 'a2ensite default-ssl'
  not_if 'test -L /etc/apache2/sites-enabled/default-ssl.conf'
  notifies :restart, 'service[apache2]', :immediately
end

# Configure SSL/TLS for Nginx
template '/etc/nginx/snippets/ssl-params.conf' do
  source 'ssl-params.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    ssl_protocols: 'TLSv1.2 TLSv1.3',
    ssl_ciphers: 'ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384',
    ssl_prefer_server_ciphers: 'off'
  )
  action :create
end

# Install and configure ModSecurity for Nginx
package 'libnginx-mod-http-modsecurity' do
  action :install
  only_if { platform?('ubuntu', 'debian') }
end

# Enable ModSecurity for Nginx
template '/etc/nginx/modsecurity/modsecurity.conf' do
  source 'modsecurity.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    sec_rule_engine: 'DetectionOnly',
    sec_audit_log: '/var/log/nginx/modsec_audit.log'
  )
  action :create
end

# Start and enable web services
%w[apache2 nginx fail2ban].each do |svc|
  service svc do
    action [:enable, :start]
    supports :status => true, :restart => true
  end
end

# Create web server security monitoring script
template '/opt/websec/monitor_web_security.sh' do
  source 'monitor_web_security.sh.erb'
  owner 'root'
  group 'root'
  mode '0750'
  variables(
    log_paths: ['/var/log/apache2/access.log', '/var/log/nginx/access.log'],
    alert_email: 'admin@example.com'
  )
  action :create
end

directory '/opt/websec' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
end