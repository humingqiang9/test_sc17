# Funções para Manipulação de Dados de Usuário

Este projeto contém funções Python para manipular dados de usuário armazenados em dicionários e salvá-los em arquivos com nomes aleatórios.

## Arquivos

### `manipular_usuario.py`
Função básica para manipular e salvar dados de usuário.

#### Funções
- `manipular_usuario(nome=None, idade=None, email=None, arquivo_saida=None)`: Cria um dicionário com dados do usuário e salva em um arquivo JSON com nome aleatório.
- `carregar_usuario(nome_arquivo)`: Função auxiliar para carregar dados de usuário de um arquivo JSON.

#### Exemplo de uso
```python
arquivo = manipular_usuario("João Silva", 30, "joao@example.com")
dados = carregar_usuario(arquivo)
```

### `manipular_usuario_avancado.py`
Versão avançada com mais recursos.

#### Funções
- `manipular_usuario(nome=None, idade=None, email=None, telefone=None, endereco=None, arquivo_saida=None, modo='w')`: Versão estendida com mais campos e modo de escrita.
- `carregar_usuario(nome_arquivo)`: Carrega dados de usuário de um arquivo JSON.
- `atualizar_usuario(nome_arquivo, novos_dados)`: Atualiza dados existentes em um arquivo.

#### Recursos avançados
- Adiciona timestamp automaticamente
- Modo de escrita (sobrescrever ou adicionar)
- Tratamento de erros
- Atualização de dados existentes

## Funcionalidades

- Armazenamento de dados em dicionário
- Geração de nomes de arquivo aleatórios
- Salvamento em formato JSON
- Suporte para múltiplos registros no mesmo arquivo
- Atualização de dados existentes

## Uso

Execute qualquer dos arquivos para ver exemplos de uso:

```bash
python manipular_usuario.py
python manipular_usuario_avancado.py
```