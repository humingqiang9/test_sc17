# Puppet class for network configuration
class puppet_network_config (
  String $network_interface = 'eth0',
  String $ip_address = '192.168.1.10',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  String $domain = 'example.com'
) {
  # Parameters for network configuration

  # Configure network interface
  file { "/etc/network/interfaces.d/${network_interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # For RedHat-based systems, configure using different approach
  if $facts['os']['family'] == 'RedHat' {
    file { "/etc/sysconfig/network-scripts/ifcfg-${network_interface}":
      ensure  => file,
      content => "TYPE=Ethernet
BOOTPROTO=static
NAME=${network_interface}
DEVICE=${network_interface}
ONBOOT=yes
IPADDR=${ip_address}
NETMASK=${netmask}
GATEWAY=${gateway}
DNS1=${dns_servers[0]}
DNS2=${dns_servers[1]}
DOMAIN=${domain}",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      notify  => Exec['restart-network'],
    }

    exec { 'restart-network':
      command     => '/sbin/service network restart',
      refreshonly => true,
    }
  }

  # For Debian-based systems
  if $facts['os']['family'] == 'Debian' {
    file { '/etc/network/interfaces.d/README':
      ensure  => file,
      content => '# Network interface configurations managed by Puppet\n',
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }

    # Configure static IP
    file_line { "configure_ip_${network_interface}":
      ensure => present,
      path   => "/etc/network/interfaces.d/${network_interface}",
      line   => "address ${ip_address}",
      match  => '^address',
    }

    file_line { "configure_netmask_${network_interface}":
      ensure => present,
      path   => "/etc/network/interfaces.d/${network_interface}",
      line   => "netmask ${netmask}",
      match  => '^netmask',
    }

    file_line { "configure_gateway":
      ensure => present,
      path   => "/etc/network/interfaces.d/${network_interface}",
      line   => "gateway ${gateway}",
      match  => '^gateway',
    }

    # Configure DNS
    file { '/etc/resolv.conf':
      ensure  => file,
      content => "domain ${domain}\nnameserver ${dns_servers[0]}\nnameserver ${dns_servers[1]}",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Install required packages
  package { ['net-tools', 'network-manager']:
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [Package['net-tools'], Package['network-manager']],
  }
}

# Define resource to configure a specific network interface
define configure_network_interface(
  String $ip_address,
  String $netmask = '255.255.255.0',
  Optional[String] $gateway = undef,
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
) {
  include puppet_network_config

  # Implementation would go here based on the target OS
  notice("Configuring interface with IP: ${ip_address}, Netmask: ${netmask}")
}