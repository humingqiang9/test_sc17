# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = true
) {
  
  # Configure network interface
  if $dhcp == true {
    # Set interface to use DHCP
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('puppet_network_config/dhcp_interface.erb'),
      notify  => Exec['restart_network'],
    }
  } else {
    # Set static IP configuration
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('puppet_network_config/static_interface.erb'),
      notify  => Exec['restart_network'],
    }
    
    # Configure gateway if specified
    if $gateway != undef {
      file_line { 'network_gateway':
        ensure => present,
        path   => '/etc/sysconfig/network',
        match  => '^GATEWAY=',
        line   => "GATEWAY=${gateway}",
      }
    }
    
    # Configure DNS servers if specified
    if $dns_servers != [] {
      file { '/etc/resolv.conf':
        ensure  => file,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => epp('puppet_network_config/resolv.conf.epp', { 'dns_servers' => $dns_servers }),
      }
    }
  }
  
  # Command to restart network services
  exec { 'restart_network':
    command     => '/sbin/service network restart',
    refreshonly => true,
  }
  
  # Alternative for systemd-based systems
  exec { 'restart_network_systemd':
    command     => '/bin/systemctl restart network.service',
    onlyif      => '/bin/systemctl is-active systemd-networkd.service',
    refreshonly => true,
  }
}

# Define to configure additional network interfaces
define puppet_network_config::interface(
  $ip_address,
  $netmask,
  $dhcp = false,
  $onboot = true
) {
  $interface_file = "/etc/sysconfig/network-scripts/ifcfg-${name}"
  
  file { $interface_file:
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/additional_interface.erb'),
    notify  => Class['puppet_network_config'],
  }
}

# Example usage:
# class { 'puppet_network_config':
#   ip_address => '192.168.1.100',
#   netmask    => '255.255.255.0',
#   gateway    => '192.168.1.1',
#   dns_servers => ['8.8.8.8', '8.8.4.4'],
#   dhcp       => false,
# }