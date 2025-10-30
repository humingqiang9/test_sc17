% Script MATLAB para plotar múltiplas linhas e salvar em arquivo com nome aleatório

% Gerar dados de exemplo para múltiplas linhas
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x).*cos(x);
y4 = 0.5*sin(2*x);

% Criar o gráfico com múltiplas linhas
figure;
plot(x, y1, 'r-', 'LineWidth', 2); % linha vermelha
hold on;
plot(x, y2, 'b--', 'LineWidth', 2); % linha azul tracejada
plot(x, y3, 'g:', 'LineWidth', 2); % linha verde pontilhada
plot(x, y4, 'm-', 'LineWidth', 2); % linha magenta

% Adicionar título e rótulos
title('Gráfico com Múltiplas Linhas');
xlabel('X');
ylabel('Y');
legend('sin(x)', 'cos(x)', 'sin(x)*cos(x)', '0.5*sin(2*x)');
grid on;

% Gerar nome de arquivo aleatório
random_name = ['plot_' num2str(randi(9999)) '.png'];

% Salvar o gráfico com o nome aleatório
saveas(gcf, random_name);

fprintf('Gráfico salvo como: %s\n', random_name);