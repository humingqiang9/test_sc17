# Exemplo de uso de processos em Elixir para concorrência
defmodule ConcorrenciaExemplo do
  # Função que será executada em um processo separado
  def worker(nome, mensagem) do
    receive do
      {:inicio, pid_origem} ->
        send(pid_origem, {:resposta, "Processo #{nome} recebeu: #{mensagem}"})
    end
  end

  # Função para demonstrar spawn de processos
  def exemplo_spawn do
    # Criando processos concorrentes
    pid1 = spawn(__MODULE__, :worker, ["Processo-1", "Olá do processo 1"])
    pid2 = spawn(__MODULE__, :worker, ["Processo-2", "Olá do processo 2"])
    pid3 = spawn(__MODULE__, :worker, ["Processo-3", "Olá do processo 3"])

    # Enviando mensagens para os processos
    send(pid1, {:inicio, self()})
    send(pid2, {:inicio, self()})
    send(pid3, {:inicio, self()})

    # Recebendo respostas
    respostas = 
      for _ <- 1..3 do
        receive do
          {:resposta, mensagem} -> mensagem
        end
      end

    respostas
  end

  # Exemplo usando Task para concorrência
  def exemplo_task do
    tasks = [
      Task.async(fn -> processar_dados("Tarefa 1", 2000) end),
      Task.async(fn -> processar_dados("Tarefa 2", 1000) end),
      Task.async(fn -> processar_dados("Tarefa 3", 1500) end)
    ]

    # Aguardando resultados
    resultados = Task.await_many(tasks, 10000)
    resultados
  end

  # Função auxiliar para simular processamento
  defp processar_dados(nome, tempo_ms) do
    Process.sleep(tempo_ms)
    "#{nome} completou após #{tempo_ms}ms"
  end

  # Exemplo usando agentes para estado compartilhado
  def exemplo_agente do
    {:ok, agente} = Agent.start_link(fn -> 0 end, name: :contador)

    # Criando processos que atualizam o contador
    1..5 |> Enum.each(fn _ ->
      spawn(fn -> 
        Agent.update(:contador, &(&1 + 1))
      end)
    end)

    # Aguardando um pouco para as atualizações ocorrerem
    Process.sleep(100)

    valor_final = Agent.get(:contador, &(&1))
    Agent.stop(:contador)
    
    valor_final
  end
end

# Executando exemplos
IO.puts("=== Exemplo de Spawn ===")
respostas = ConcorrenciaExemplo.exemplo_spawn()
Enum.each(respostas, fn resposta -> IO.puts(resposta) end)

IO.puts("\n=== Exemplo de Task ===")
resultados = ConcorrenciaExemplo.exemplo_task()
Enum.each(resultados, fn resultado -> IO.puts(resultado) end)

IO.puts("\n=== Exemplo de Agente ===")
contador_final = ConcorrenciaExemplo.exemplo_agente()
IO.puts("Contador final: #{contador_final}")

# Demonstração de envio e recepção de mensagens entre processos
IO.puts("\n=== Exemplo de Mensagens entre Processos ===")
pid_principal = self()

pid_filho = spawn(fn ->
  Process.sleep(500)
  send(pid_principal, {:mensagem_do_filho, "Olá do processo filho!"})
end)

receive do
  {:mensagem_do_filho, conteudo} -> 
    IO.puts(conteudo)
after
  2000 -> 
    IO.puts("Timeout: Nenhuma mensagem recebida")
end