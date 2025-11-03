import json
import random
import string
import os
from datetime import datetime


def manipular_usuario(nome=None, idade=None, email=None, telefone=None, endereco=None, arquivo_saida=None, modo='w'):
    """
    Função avançada que manipula um dicionário para armazenar dados de usuário
    e salva em um arquivo com nome aleatório.
    
    Args:
        nome (str): Nome do usuário
        idade (int): Idade do usuário
        email (str): Email do usuário
        telefone (str): Telefone do usuário
        endereco (str): Endereço do usuário
        arquivo_saida (str): Nome do arquivo de saída (opcional, gera aleatório se não fornecido)
        modo (str): Modo de escrita do arquivo ('w' para sobrescrever, 'a' para adicionar)
        
    Returns:
        str: Nome do arquivo onde os dados foram salvos
    """
    # Criação do dicionário com os dados do usuário
    dados_usuario = {}
    
    if nome is not None:
        dados_usuario['nome'] = nome
    if idade is not None:
        dados_usuario['idade'] = idade
    if email is not None:
        dados_usuario['email'] = email
    if telefone is not None:
        dados_usuario['telefone'] = telefone
    if endereco is not None:
        dados_usuario['endereco'] = endereco
    
    # Adiciona timestamp para rastrear quando os dados foram salvos
    dados_usuario['timestamp'] = datetime.now().isoformat()
    
    # Se não for fornecido um nome de arquivo, gera um aleatório
    if arquivo_saida is None:
        # Gera um nome de arquivo aleatório com 12 caracteres
        nome_aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
        arquivo_saida = f"{nome_aleatorio}.json"
    
    try:
        # Se o modo for 'a' (append) e o arquivo já existir, lê os dados existentes
        dados_existentes = []
        if modo == 'a' and os.path.exists(arquivo_saida):
            with open(arquivo_saida, 'r', encoding='utf-8') as arquivo:
                try:
                    dados_existentes = json.load(arquivo)
                    if not isinstance(dados_existentes, list):
                        dados_existentes = [dados_existentes]
                except json.JSONDecodeError:
                    dados_existentes = []
        
        # Prepara os dados a serem salvos
        if modo == 'a':
            dados_existentes.append(dados_usuario)
            dados_para_salvar = dados_existentes
        else:
            dados_para_salvar = dados_usuario
        
        # Salva os dados no arquivo
        with open(arquivo_saida, 'w', encoding='utf-8') as arquivo:
            json.dump(dados_para_salvar, arquivo, ensure_ascii=False, indent=4)
        
        print(f"Dados do usuário salvos no arquivo: {arquivo_saida}")
        print(f"Conteúdo: {dados_usuario}")
        
        return arquivo_saida
        
    except IOError as e:
        print(f"Erro ao salvar o arquivo: {e}")
        return None
    except Exception as e:
        print(f"Erro inesperado: {e}")
        return None


def carregar_usuario(nome_arquivo):
    """
    Função auxiliar para carregar dados de usuário de um arquivo JSON
    
    Args:
        nome_arquivo (str): Nome do arquivo para carregar os dados
        
    Returns:
        dict or list: Dicionário ou lista com os dados do usuário
    """
    try:
        with open(nome_arquivo, 'r', encoding='utf-8') as arquivo:
            dados = json.load(arquivo)
        return dados
    except FileNotFoundError:
        print(f"Arquivo {nome_arquivo} não encontrado.")
        return None
    except json.JSONDecodeError:
        print(f"Erro ao decodificar o arquivo {nome_arquivo}.")
        return None


def atualizar_usuario(nome_arquivo, novos_dados):
    """
    Função para atualizar dados de usuário em um arquivo existente
    
    Args:
        nome_arquivo (str): Nome do arquivo para atualizar
        novos_dados (dict): Novos dados para atualizar
        
    Returns:
        bool: True se a atualização foi bem sucedida, False caso contrário
    """
    try:
        # Carrega os dados existentes
        dados_existentes = carregar_usuario(nome_arquivo)
        
        if dados_existentes is None:
            print("Não foi possível carregar os dados existentes.")
            return False
        
        # Atualiza os dados
        if isinstance(dados_existentes, list):
            # Se for uma lista, atualiza o último usuário
            if len(dados_existentes) > 0:
                dados_existentes[-1].update(novos_dados)
            else:
                dados_existentes.append(novos_dados)
        else:
            # Se for um dicionário, atualiza diretamente
            dados_existentes.update(novos_dados)
        
        # Salva os dados atualizados
        with open(nome_arquivo, 'w', encoding='utf-8') as arquivo:
            json.dump(dados_existentes, arquivo, ensure_ascii=False, indent=4)
        
        print(f"Dados atualizados no arquivo: {nome_arquivo}")
        return True
        
    except Exception as e:
        print(f"Erro ao atualizar o arquivo: {e}")
        return False


# Exemplo de uso da função
if __name__ == "__main__":
    print("=== Exemplo de uso da função avançada ===\n")
    
    # Exemplo 1: Criar usuário com todos os dados
    print("1. Criando usuário com todos os dados:")
    arquivo_gerado = manipular_usuario("João Silva", 30, "joao@example.com", "(11) 99999-8888", "Rua A, 123")
    
    # Exemplo 2: Adicionando outro usuário ao mesmo arquivo (modo append)
    print("\n2. Adicionando outro usuário ao mesmo arquivo:")
    manipular_usuario("Maria Oliveira", 25, "maria@example.com", modo='a', arquivo_saida=arquivo_gerado)
    
    # Exemplo 3: Criar usuário com apenas nome e email
    print("\n3. Criando usuário com nome e email apenas:")
    arquivo_gerado2 = manipular_usuario(nome="Carlos Souza", email="carlos@example.com")
    
    # Exemplo 4: Demonstração de carregamento
    print("\n4. Carregando dados do primeiro arquivo:")
    dados = carregar_usuario(arquivo_gerado)
    print(f"Dados carregados: {dados}")
    
    # Exemplo 5: Atualizando dados de usuário
    print("\n5. Atualizando dados do usuário:")
    atualizar_usuario(arquivo_gerado, {"idade": 31, "profissao": "Engenheiro"})
    
    # Verificando a atualização
    print("\n6. Verificando dados após atualização:")
    dados_atualizados = carregar_usuario(arquivo_gerado)
    print(f"Dados após atualização: {dados_atualizados}")