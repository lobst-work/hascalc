module Tokenizer where

data Token = TPlus
           | TMinus
           | TMul
           | TDiv
           | TLParen
           | TRParen
           | TNum Double
  deriving (Show, Eq)

tokenize :: String -> [Token]
tokenize [] = []
tokenize (c:cs)
  | c == ' ' = tokenize cs
  | c == '+' = TPlus : tokenize cs
  | c == '-' = TMinus : tokenize cs
  | c == '*' = TMul : tokenize cs
  | c == '/' = TDiv : tokenize cs
  | c == '(' = TLParen : tokenize cs
  | c == ')' = TRParen : tokenize cs
  | otherwise = error ("Unbekanntes Zeichen: " ++ [c])
