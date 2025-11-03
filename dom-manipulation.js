// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const length = 10;
    
    for (let i = 0; i < length; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return result + '.' + extension;
}

// Função para alterar o texto de elementos do DOM
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        return true;
    }
    console.error(`Element with ID '${elementId}' not found.`);
    return false;
}

// Função para salvar o conteúdo em um arquivo
function saveToFile(content, filename) {
    const blob = new Blob([content], { type: 'text/plain' });
    const url = URL.createObjectURL(blob);
    
    const a = document.createElement('a');
    a.href = url;
    a.download = filename;
    
    document.body.appendChild(a);
    a.click();
    
    // Limpar
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
}

// Função para obter o conteúdo atualizado do DOM
function getDOMContent() {
    return document.documentElement.outerHTML;
}

// Função principal que manipula o DOM e salva em arquivo
function manipulateDOMAndSave() {
    // Alterar o texto dos elementos
    changeElementText('main-title', 'Updated Title - DOM Manipulated!');
    changeElementText('main-paragraph', 'This paragraph text has been updated through DOM manipulation.');
    
    // Gerar nome de arquivo aleatório
    const randomFileName = generateRandomFileName('html');
    
    // Obter o conteúdo atualizado do DOM
    const updatedContent = getDOMContent();
    
    // Salvar o conteúdo em um arquivo
    saveToFile(updatedContent, randomFileName);
    
    console.log(`DOM manipulated and saved to ${randomFileName}`);
}

// Adicionar evento ao botão para executar a função
document.addEventListener('DOMContentLoaded', function() {
    const button = document.getElementById('change-text-btn');
    if (button) {
        button.addEventListener('click', manipulateDOMAndSave);
    }
    
    // Alternativamente, executar automaticamente quando o script for carregado
    // manipulateDOMAndSave();
});