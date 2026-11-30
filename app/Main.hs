module Main where

import Tokenizer

main :: IO ()
main = do
    putStrLn "Hallo von HasCalc!"
    putStrLn (show (zahl) ++ " zum Quadrat ist " ++ show (quadrat (zahl)))

quadrat :: Int -> Int
quadrat x = x * x

zahl :: Int
zahl = 3