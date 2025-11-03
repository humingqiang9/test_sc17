import json
import random
import string
import os


def manipular_usuario(nome=None, idade=None, email=None, arquivo_saida=None):
    """
    Função que manipula um dicionário para armazenar dados de usuário
    e salva em um arquivo com nome aleatório.
    
    Args:
        nome (str): Nome do usuário
        idade (int): Idade do usuário
        email (str): Email do usuário
        arquivo_saida (str): Nome do arquivo de saída (opcional, gera aleatório se não fornecido)
        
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
    
    # Se não for fornecido um nome de arquivo, gera um aleatório
    if arquivo_saida is None:
        # Gera um nome de arquivo aleatório com 10 caracteres
        nome_aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        arquivo_saida = f"{nome_aleatorio}.json"
    
    # Salva os dados no arquivo
    with open(arquivo_saida, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_usuario, arquivo, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário salvos no arquivo: {arquivo_saida}")
    print(f"Conteúdo: {dados_usuario}")
    
    return arquivo_saida


def carregar_usuario(nome_arquivo):
    """
    Função auxiliar para carregar dados de usuário de um arquivo JSON
    
    Args:
        nome_arquivo (str): Nome do arquivo para carregar os dados
        
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(nome_arquivo, 'r', encoding='utf-8') as arquivo:
        dados = json.load(arquivo)
    return dados


# Exemplo de uso da função
if __name__ == "__main__":
    # Exemplo 1: Criar usuário com todos os dados
    arquivo_gerado = manipular_usuario("João Silva", 30, "joao@example.com")
    
    # Exemplo 2: Criar usuário com nome e email apenas
    arquivo_gerado2 = manipular_usuario(nome="Maria Oliveira", email="maria@example.com")
    
    # Exemplo 3: Criar usuário com nome e idade apenas, especificando nome de arquivo
    arquivo_gerado3 = manipular_usuario(nome="Carlos Souza", idade=25, arquivo_saida="usuario_carlos.json")
    
    # Demonstração de carregamento
    print("\nCarregando dados do primeiro usuário:")
    dados = carregar_usuario(arquivo_gerado)
    print(dados)