# Chef recipe for database server setup
#
# This recipe installs and configures various database systems

# Install database packages based on requirements
%w[postgresql postgresql-contrib mysql-server redis-server mongodb].each do |db_pkg|
  package db_pkg do
    action :install
    not_if { platform?('windows') }
  end
end

# Configure PostgreSQL
template '/etc/postgresql/*/main/postgresql.conf' do
  source 'postgresql.conf.erb'
  owner 'postgres'
  group 'postgres'
  mode '0600'
  variables(
    max_connections: 100,
    shared_buffers: '256MB',
    effective_cache_size: '1GB',
    maintenance_work_mem: '64MB',
    checkpoint_completion_target: 0.9,
    wal_buffers: '8MB',
    default_statistics_target: 100,
    random_page_cost: 1.1,
    effective_io_concurrency: 200,
    min_wal_size: '1GB',
    max_wal_size: '4GB'
  )
  action :create
  notifies :restart, 'service[postgresql]', :immediately
end

# Configure MySQL
template '/etc/mysql/mysql.conf.d/mysqld.cnf' do
  source 'mysqld.cnf.erb'
  owner 'mysql'
  group 'mysql'
  mode '0644'
  variables(
    bind_address: '127.0.0.1',
    max_connections: 200,
    innodb_buffer_pool_size: '512M',
    innodb_log_file_size: '64M'
  )
  action :create
  notifies :restart, 'service[mysql]', :immediately
end

# Initialize PostgreSQL
execute 'initialize_postgresql' do
  command 'postgresql-setup --initdb --unit postgresql'
  not_if 'test -f /var/lib/pgsql/data/PG_VERSION'
  only_if { platform?('centos', 'rhel') }
end

# Create database directories
[
  '/var/lib/mysql/custom',
  '/var/lib/postgresql/custom',
  '/var/lib/redis/backup'
].each do |dir_path|
  directory dir_path do
    owner case File.basename(File.dirname(dir_path))
           when 'mysql' then 'mysql'
           when 'postgresql' then 'postgres'
           when 'redis' then 'redis'
           end
    group case File.basename(File.dirname(dir_path))
          when 'mysql' then 'mysql'
          when 'postgresql' then 'postgres'
          when 'redis' then 'redis'
          end
    mode '0755'
    action :create
    recursive true
  end
end

# Configure Redis
template '/etc/redis/redis.conf' do
  source 'redis.conf.erb'
  owner 'redis'
  group 'redis'
  mode '0640'
  variables(
    bind_address: '127.0.0.1',
    port: 6379,
    maxmemory: '256mb',
    maxmemory_policy: 'allkeys-lru',
    save_time: '900 1 300 10 60 10000'
  )
  action :create
  notifies :restart, 'service[redis]', :immediately
end

# Enable and start database services
%w[postgresql mysql redis].each do |db_service|
  service db_service do
    action [:enable, :start]
    supports :status => true, :restart => true, :reload => true
  end
end

# Create initial databases
execute 'create_initial_databases' do
  command <<-EOH
    sudo -u postgres psql -c "CREATE DATABASE app_db;"
    sudo -u postgres psql -c "CREATE USER app_user WITH PASSWORD 'securepassword';"
    sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE app_db TO app_user;"
  EOH
  not_if 'sudo -u postgres psql -lqt | grep -qw app_db'
  action :run
end