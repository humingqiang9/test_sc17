# Chef recipe to create a user
# This recipe creates a new user account on the system

user 'john_doe' do
  comment 'John Doe User'
  uid 1001
  gid 'users'
  shell '/bin/bash'
  home '/home/john_doe'
  password '$6$rounds=65536$salt$hash' # SHA-512 hashed password
  action :create
end
