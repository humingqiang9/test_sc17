import subprocess
import random
import string
import pwd
import os


class Puppet:
    """
    Clase Puppet para gestionar usuarios del sistema.
    Proporciona métodos para crear, eliminar, modificar usuarios y gestionar sus propiedades.
    """
    
    def __init__(self):
        """Inicializa la clase Puppet."""
        self.system_users = self.get_system_users()
    
    def get_system_users(self):
        """Obtiene la lista de usuarios del sistema."""
        try:
            result = subprocess.run(['getent', 'passwd'], capture_output=True, text=True, check=True)
            users = []
            for line in result.stdout.strip().split('\n'):
                if line:
                    username = line.split(':')[0]
                    users.append(username)
            return users
        except subprocess.CalledProcessError:
            return []
    
    def create_user(self, username, password=None, home_dir=True, shell='/bin/bash'):
        """
        Crea un nuevo usuario en el sistema.
        
        Args:
            username (str): Nombre del usuario a crear
            password (str, optional): Contraseña para el usuario
            home_dir (bool): Si se debe crear directorio home
            shell (str): Shell para el usuario
        
        Returns:
            bool: True si se creó exitosamente, False en caso contrario
        """
        try:
            # Verificar si el usuario ya existe
            if username in self.system_users:
                print(f"El usuario {username} ya existe.")
                return False
            
            # Comando para crear usuario
            cmd = ['useradd']
            if home_dir:
                cmd.append('-m')
            if shell:
                cmd.extend(['-s', shell])
            cmd.append(username)
            
            # Ejecutar comando con sudo
            subprocess.run(['sudo'] + cmd, check=True)
            
            # Establecer contraseña si se proporciona
            if password:
                subprocess.run(['sudo', 'usermod', '--password', password, username], check=True)
            
            # Actualizar la lista de usuarios
            self.system_users = self.get_system_users()
            print(f"Usuario {username} creado exitosamente.")
            return True
            
        except subprocess.CalledProcessError as e:
            print(f"Error al crear el usuario {username}: {e}")
            return False
    
    def delete_user(self, username, remove_home=False):
        """
        Elimina un usuario del sistema.
        
        Args:
            username (str): Nombre del usuario a eliminar
            remove_home (bool): Si se debe eliminar también el directorio home
        
        Returns:
            bool: True si se eliminó exitosamente, False en caso contrario
        """
        try:
            # Verificar si el usuario existe
            if username not in self.system_users:
                print(f"El usuario {username} no existe.")
                return False
            
            # Comando para eliminar usuario
            cmd = ['userdel']
            if remove_home:
                cmd.append('-r')
            cmd.append(username)
            
            # Ejecutar comando con sudo
            subprocess.run(['sudo'] + cmd, check=True)
            
            # Actualizar la lista de usuarios
            self.system_users = self.get_system_users()
            print(f"Usuario {username} eliminado exitosamente.")
            return True
            
        except subprocess.CalledProcessError as e:
            print(f"Error al eliminar el usuario {username}: {e}")
            return False
    
    def change_user_password(self, username, new_password):
        """
        Cambia la contraseña de un usuario.
        
        Args:
            username (str): Nombre del usuario
            new_password (str): Nueva contraseña
        
        Returns:
            bool: True si se cambió exitosamente, False en caso contrario
        """
        try:
            # Verificar si el usuario existe
            if username not in self.system_users:
                print(f"El usuario {username} no existe.")
                return False
            
            # Cambiar contraseña
            subprocess.run(['sudo', 'usermod', '--password', new_password, username], check=True)
            print(f"Contraseña del usuario {username} cambiada exitosamente.")
            return True
            
        except subprocess.CalledProcessError as e:
            print(f"Error al cambiar la contraseña del usuario {username}: {e}")
            return False
    
    def add_user_to_group(self, username, group_name):
        """
        Agrega un usuario a un grupo.
        
        Args:
            username (str): Nombre del usuario
            group_name (str): Nombre del grupo
        
        Returns:
            bool: True si se agregó exitosamente, False en caso contrario
        """
        try:
            # Verificar si el usuario existe
            if username not in self.system_users:
                print(f"El usuario {username} no existe.")
                return False
            
            # Agregar usuario al grupo
            subprocess.run(['sudo', 'usermod', '-aG', group_name, username], check=True)
            print(f"Usuario {username} agregado al grupo {group_name} exitosamente.")
            return True
            
        except subprocess.CalledProcessError as e:
            print(f"Error al agregar el usuario {username} al grupo {group_name}: {e}")
            return False
    
    def list_users(self):
        """Lista todos los usuarios del sistema."""
        return self.system_users
    
    def user_exists(self, username):
        """Verifica si un usuario existe en el sistema."""
        return username in self.system_users


# Ejemplo de uso
if __name__ == "__main__":
    puppet = Puppet()
    print("Usuarios del sistema:", puppet.list_users())