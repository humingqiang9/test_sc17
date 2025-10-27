# Puppet class for network configuration
class network_config (
  # Parameters for network configuration
  String $interface = 'eth0',
  Optional[String] $ip_address = undef,
  Optional[String] $netmask = undef,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns_servers = [],
  Optional[String] $domain = undef,
) {
  
  # Configure network interface if IP address is provided
  if $ip_address {
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Configure DNS settings if DNS servers are provided
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('network_config/resolv.conf.epp'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Configure hostname if domain is specified
  if $domain {
    file { '/etc/hostname':
      ensure  => file,
      content => "${fqdn}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface}'],
    ],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  package { 'net-tools':
    ensure => installed,
  }
}

# Example usage of the class:
# include network_config
# 
# or with parameters:
# class { 'network_config':
#   interface   => 'eth0',
#   ip_address  => '192.168.1.100',
#   netmask     => '255.255.255.0',
#   gateway     => '192.168.1.1',
#   dns_servers => ['8.8.8.8', '8.8.4.4'],
#   domain      => 'example.com',
# }