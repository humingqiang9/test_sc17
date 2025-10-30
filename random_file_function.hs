{-# LANGUAGE OverloadedStrings #-}

import System.Random
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandomFile :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomFile func xs = do
    -- Aplicar la función a la lista
    let result = map func xs
    
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    
    -- Guardar el resultado en el archivo
    writeFile randomName (show result)
    putStrLn $ "Resultado guardado en: " ++ randomName

-- Función auxiliar para generar un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- newStdGen
    let randomChars = take 10 (randomRs ('a','z') gen)
    return $ "output_" ++ randomChars ++ ".txt"

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let square x = x * x
    
    applyAndSaveRandomFile square numbers