main :: IO ()
main = readFile "./day1-input.txt"
    >>=  print
    . length
    . filter (==0)
    . scanl (\x y -> (x+y) `mod` 100) 50
    . fmap (\x -> case x of
        ('L': v) -> -read v
        ('R': v) -> read v) . lines
