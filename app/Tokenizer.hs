module Tokenizer where
import Data.Char (isDigit)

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
--  | isDigit c = TNum (read [c]) : tokenize cs
  | isDigit c = TNum (read head): tokenize tail
  | otherwise = error ("Unbekanntes Zeichen: " ++ [c])
  where (head, tail) = span isDigit (c:cs)
