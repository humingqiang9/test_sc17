# Chef recipe to create a user

user 'random_user' do
  comment 'Random User'
  uid 1002
  gid 'users'
  home '/home/random_user'
  shell '/bin/bash'
  manage_home true
  action [:create, :manage]
end

# Create the user's home directory
directory '/home/random_user' do
  owner 'random_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end
