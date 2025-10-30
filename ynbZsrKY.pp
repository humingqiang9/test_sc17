# Recurso definido em Puppet para múltiplas instâncias de um serviço
define multiple_instances_service (
  String $ensure = 'present',
  String $version = 'latest',
  String $config_dir = "/etc/${name}",
  Array[String] $instances = [],
) {
  # Cria o diretório base para o serviço
  file { "/etc/${name}":
    ensure => directory,
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
  }

  # Cria uma instância do serviço para cada item na lista de instâncias
  $instances.each |$instance| {
    file { "${config_dir}/${instance}.conf":
      ensure  => $ensure,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template("multiple_instances_service/${name}/${instance}.erb"),
    }

    # Define o serviço para cada instância
    service { "${name}-${instance}":
      ensure     => running,
      enable     => true,
      hasrestart => true,
      hasstatus  => true,
      require    => File["${config_dir}/${instance}.conf"],
    }
  }

  # Instala o pacote do serviço
  package { $name:
    ensure => $version,
  }
}

# Exemplo de uso do recurso definido
multiple_instances_service { 'nginx':
  instances => ['web1', 'web2', 'api1', 'api2'],
  version   => 'latest',
}

multiple_instances_service { 'apache':
  instances => ['frontend', 'backend'],
  version   => '2.4.*',
}