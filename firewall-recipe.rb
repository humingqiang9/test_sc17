# Chef Recipe to Configure Firewall Rules
#
# This recipe configures firewall rules using the firewall cookbook

# Install the firewall cookbook resource
include_recipe 'firewall::default'

# Enable the firewall service
firewall 'default' do
  action [:enable, :create]
end

# Allow SSH connections (port 22)
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTP connections (port 80)
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTPS connections (port 443)
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action   :allow
end

# Allow loopback connections (important for local services)
firewall_rule 'allow_loopback' do
  interface 'lo'
  action :allow
end

# Optionally, you can block all other incoming connections by default
# firewall_rule 'block_all_other_incoming' do
#   action :block
#   direction :in
# end