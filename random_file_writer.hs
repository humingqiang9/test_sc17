import System.Random
import System.IO
import Data.Time

-- Gera um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Obtém timestamp atual
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    -- Gera um número aleatório
    randomNum <- randomIO :: IO Int
    let positiveNum = abs randomNum `mod` 100000  -- Garante um número positivo de até 5 dígitos
    return $ "random_output_" ++ show positiveNum ++ "_" ++ timestamp ++ ".txt"

-- Lê entrada do usuário até que uma linha vazia seja inserida
readUserInput :: IO String
readUserInput = do
    putStrLn "Digite seu texto (pressione Enter em uma linha vazia para finalizar):"
    lines <- readLines []
    return $ unlines lines
  where
    readLines acc = do
        line <- getLine
        if null line
            then return $ reverse acc
            else readLines (line : acc)

main :: IO ()
main = do
    putStrLn "Programa para salvar entrada do usuário em arquivo com nome aleatório"
    
    -- Lê a entrada do usuário
    userInput <- readUserInput
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName