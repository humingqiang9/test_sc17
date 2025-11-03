# Chef Recipe to Configure Firewall Rules
#
# This recipe configures firewall rules using the firewall resource.
# It demonstrates common firewall configurations for typical server setups.

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action    :allow
end

# Allow loopback connections
firewall_rule 'allow loopback' do
  interface 'lo'
  direction :in
  action    :allow
end

# Allow established connections
firewall_rule 'allow established connections' do
  connection_state [:related, :established]
  direction :in
  action    :allow
end

# Block all other incoming connections by default
firewall_rule 'deny all other incoming' do
  direction :in
  action    :block
end

# Example: Block specific IP address
firewall_rule 'block suspicious ip' do
  source '192.168.1.100'
  direction :in
  action    :block
end

# Example: Allow specific subnet
firewall_rule 'allow internal subnet' do
  source '192.168.1.0/24'
  direction :in
  action    :allow
end