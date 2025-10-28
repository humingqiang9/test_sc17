# Puppet class for network configuration
class puppet_network_config {
  # Define network interfaces
  define network_interface (
    String $ipaddress,
    String $netmask,
    String $interface,
    Boolean $enable = true,
  ) {
    # Create network interface configuration file
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => $enable ? {
        true  => file,
        false => absent,
      },
      content => template('puppet_network_config/interface.erb'),
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Install network management package
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure     => running,
    enable     => true,
    hasrestart => true,
    hasstatus  => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    require => Package['net-tools'],
  }

  # Define a host entry
  define host_entry (
    String $ip,
    String $hostname,
  ) {
    host { $hostname:
      ip       => $ip,
      ensure   => present,
      provider => hosts,
    }
  }

  # Configure firewall rules (iptables)
  define firewall_rule (
    String $proto,
    Integer $port,
    String $action = 'accept',
    String $source = 'any',
  ) {
    exec { "firewall-rule-${port}":
      command => $action == 'accept' ?
        "/sbin/iptables -A INPUT -p ${proto} --dport ${port} -j ACCEPT" :
        "/sbin/iptables -A INPUT -p ${proto} --dport ${port} -j DROP",
      onlyif  => "/sbin/iptables -L INPUT -n | grep -q '${proto} dpt:${port}'",
      require => Package['iptables'],
    }

    package { 'iptables':
      ensure => installed,
    }
  }
}