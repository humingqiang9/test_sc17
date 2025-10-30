// Bancada de testes para um flip-flop tipo D
module flipflop_test;

  // Declaração de sinais
  reg clk, reset, d;
  wire q, q_bar;

  // Instanciação do flip-flop (supondo que tenhamos um módulo chamado d_flipflop)
  // Como não temos o módulo real, criaremos um exemplo de flip-flop D para testar
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Gerando clock com período de 10 unidades de tempo
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Inverte o clock a cada 5 unidades de tempo
  end

  // Procedimento de teste
  initial begin
    // Inicializando sinais
    reset = 1;
    d = 0;
    
    // Espera um ciclo de clock
    #10;
    
    // Libera o reset
    reset = 0;
    
    // Testa diferentes valores de entrada
    #10 d = 1;
    #10 d = 0;
    #10 d = 1;
    #10 d = 0;
    
    // Testa com reset ativado
    #10 reset = 1;
    #10 reset = 0;
    
    // Testa mais alguns valores
    #10 d = 1;
    #10 d = 0;
    
    // Finaliza a simulação
    #20 $finish;
  end

  // Monitoramento dos sinais
  initial begin
    $monitor("Tempo: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule

// Módulo do flip-flop D para fins de demonstração
module d_flipflop(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Atribuição do complemento
  assign q_bar = ~q;

  // Lógica do flip-flop
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule