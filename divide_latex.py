import re
import random
import string

def generate_random_filename(extension=".tex"):
    """Gera um nome de arquivo aleatório com a extensão especificada."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def split_latex_document(input_file):
    """Divide um documento LaTeX em seções e subseções."""
    with open(input_file, 'r', encoding='utf-8') as file:
        content = file.read()
    
    # Divide o conteúdo em partes
    parts = []
    
    # Encontra o início do documento
    begin_doc_match = re.search(r'\\begin\{document\}', content)
    if not begin_doc_match:
        print("Erro: \\begin{document} não encontrado")
        return
    
    # Adiciona o cabeçalho antes do \begin{document}
    header = content[:begin_doc_match.end()]
    parts.append(("header", header))
    
    # Conteúdo após \begin{document}
    document_content = content[begin_doc_match.end():]
    
    # Encontra o \end{document}
    end_doc_match = re.search(r'\\end\{document\}', document_content)
    if end_doc_match:
        main_content = document_content[:end_doc_match.start()]
        footer = document_content[end_doc_match.start():]
        parts.append(("footer", footer))
    else:
        main_content = document_content
    
    # Expressões regulares para encontrar seções e subseções
    section_pattern = r'(\\section\{.*?\}|\\subsection\{.*?\})'
    
    # Divide o conteúdo principal em blocos de seções
    blocks = re.split(section_pattern, main_content)
    
    current_block = ""
    current_type = "content"
    
    for block in blocks:
        if re.match(r'\\section\{', block):
            # Salva o bloco anterior se existir
            if current_block.strip():
                parts.append((current_type, current_block.strip()))
            
            # Define o novo tipo como seção
            current_type = "section"
            current_block = block
        elif re.match(r'\\subsection\{', block):
            # Salva o bloco anterior se existir
            if current_block.strip():
                parts.append((current_type, current_block.strip()))
            
            # Define o novo tipo como subseção
            current_type = "subsection"
            current_block = block
        else:
            # É conteúdo após uma seção/subseção
            current_block += block
    
    # Adiciona o último bloco se existir
    if current_block.strip():
        parts.append((current_type, current_block.strip()))
    
    # Gera um nome de arquivo aleatório
    output_filename = generate_random_filename()
    
    # Escreve as partes no novo arquivo
    with open(output_filename, 'w', encoding='utf-8') as output_file:
        for part_type, part_content in parts:
            output_file.write(f"% --- {part_type.upper()} ---\n")
            output_file.write(part_content)
            output_file.write("\n\n")
    
    print(f"Documento dividido salvo em: {output_filename}")
    return output_filename

# Executa a função com o arquivo de entrada
input_file = "/workspace/document.tex"
split_latex_document(input_file)