{-# LANGUAGE OverloadedStrings #-}

import System.Random
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSave :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSave f xs = do
    randomName <- generateRandomName
    let result = map f xs
    TIO.writeFile (randomName ++ ".txt") (T.pack $ show result)
    putStrLn $ "Resultado guardado en " ++ randomName ++ ".txt"

-- Genera un nombre de archivo aleatorio
generateRandomName :: IO String
generateRandomName = do
    gen <- getStdGen
    let (randomValue, newGen) = randomR (1000, 9999) gen
    setStdGen newGen
    return $ "output_" ++ show randomValue

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1..5]
    applyAndSave (^2) numbers  -- Aplica la función de elevar al cuadrado a la lista de números