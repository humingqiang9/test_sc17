import System.Random
import Control.Monad
import Data.Char

-- Função para gerar um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- getStdGen
    let (randomNum, newGen) = randomR (100000, 999999) gen
    return $ "random_file_" ++ show randomNum ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Enter duas vezes para finalizar):"
    
    -- Lê múltiplas linhas até encontrar uma linha vazia
    lines <- readMultipleLines []
    
    -- Gera nome aleatório para o arquivo
    fileName <- generateRandomFileName
    
    -- Escreve as linhas no arquivo
    writeFile fileName (unlines lines)
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName

-- Função auxiliar para ler múltiplas linhas até encontrar uma linha vazia
readMultipleLines :: [String] -> IO [String]
readMultipleLines lines = do
    line <- getLine
    if null line
        then return (reverse lines)  -- Retorna as linhas na ordem correta
        else readMultipleLines (line:lines)