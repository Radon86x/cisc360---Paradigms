--a2: Mathieu Chretien 20386921
import Data.Char (ord)


-- Q1
divisible_by :: Int -> Char -> Bool
divisible_by n ch = (ord ch `mod` n) == 0
rewrite :: (Char -> Bool) -> String -> String
rewrite _ []     = []
rewrite rule (c:cs)
  | rule c       = c : c : rewrite rule cs
  | otherwise    = c       : rewrite rule cs
  
-- Q1 tests
test_rewrite1 = rewrite (== ' ') "hi all"          -- "hi  all"
test_rewrite2 = rewrite (divisible_by 2) "CombinatorFest"
-- expected: "CoommbinnaattoorrFFesstt" (letters with even ASCII are doubled)
test_rewrite3 = rewrite (\ch -> ch `elem` "aeiou") "haskell"
-- "haaseelll"

-- Q2
listCompare :: ([Int], [Int]) -> [Bool]
listCompare ([], [])         = []
listCompare (x:xs, y:ys)     = (x < y) : listCompare (xs, ys)
listCompare (x:xs, [])       = False   : listCompare (xs, [])
listCompare ([],   y:ys)     = False   : listCompare ([], ys)

-- Q2 tests
test_listCompare1 = listCompare ([1,2,3], [2,1,4])           -- [True,False,True]
test_listCompare2 = listCompare ([5,4,3,2], [2,9])           -- [False,True,False,False]
test_listCompare3 = listCompare ([], [1,2])                  -- [False,False]

-- Q3
mySum :: [Int] -> Int
mySum []     = 0
mySum (x:xs) = x + mySum xs

-- Q3 tests
test_mySum1 = mySum []            -- 0
test_mySum2 = mySum [1,2,3,4]     -- 10
test_mySum3 = mySum [10,-3,2]     -- 9

-- Q4
removeLastTwo :: [a] -> [a]
removeLastTwo []           = []
removeLastTwo [_]          = []
removeLastTwo [_,_]        = []
removeLastTwo (x:y:z:rest) = x : removeLastTwo (y:z:rest)

-- Q4tests
test_remove1 = removeLastTwo ([] :: [Int])     -- []
test_remove2 = removeLastTwo [1]               -- []
test_remove3 = removeLastTwo [1,2]             -- []
test_remove4 = removeLastTwo [1,2,3]           -- [1]
test_remove5 = removeLastTwo [1,2,3,4,5]       -- [1,2,3]

-- Q5
myLength :: [a] -> Int
myLength []     = 0
myLength (_:xs) = 1 + myLength xs

-- Q5 tests
test_len1 = myLength ([] :: [Char])  -- 0
test_len2 = myLength "abc"           -- 3
test_len3 = myLength [10,20,30]      -- 3

-- Q6
myReverse :: [a] -> [a]
myReverse []     = []
myReverse (x:xs) = myReverse xs ++ [x]

-- Q6 tests
test_rev1 = myReverse ([] :: [Int])  -- []
test_rev2 = myReverse [1,2,3]        -- [3,2,1]
test_rev3 = myReverse "abc"          -- "cba"




-- Q7
keepEven :: [Int] -> [Int]
keepEven [] = []
keepEven (x:xs)
  | even x    = x : keepEven xs
  | otherwise =     keepEven xs

-- Q7 tests
test_even1 = keepEven []            -- []
test_even2 = keepEven [1,2,3,4,5]   -- [2,4]
test_even3 = keepEven [2,4,6]       -- [2,4,6]




-- Q8
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)

-- Q8 tests
test_twice1 = applyTwice (+1) 5     -- 7
test_twice2 = applyTwice (*2) 3     -- 12
test_twice3 = applyTwice reverse [1,2,3]  -- [1,2,3] (reverse twice)




-- Q9
myMap :: (a -> b) -> [a] -> [b]
myMap _ []     = []
myMap f (x:xs) = f x : myMap f xs

-- Q9 tests
test_map1 = myMap (+1) [1,2,3]      -- [2,3,4]
test_map2 = myMap toUpper "abc"     -- "ABC"
  where toUpper c = chrUpper c
        chrUpper c = toEnum (ord c - 32) :: Char  -- crude ASCII uppercase (A–Z)




-- Q10
myFilter :: (a -> Bool) -> [a] -> [a]
myFilter _ [] = []
myFilter p (x:xs)
  | p x       = x : myFilter p xs
  | otherwise =     myFilter p xs

-- Q10 tests
test_filter1 = myFilter even [1..6]    -- [2,4,6]
test_filter2 = myFilter (>3) [1..5]    -- [4,5]
test_filter3 = myFilter (const True) []::[Int]  -- []




-- Q11
duplicateLetters :: String -> String
duplicateLetters []     = []
duplicateLetters (c:cs) = c:c : duplicateLetters cs

-- Q11 tests
test_dups1 = duplicateLetters ""        -- ""
test_dups2 = duplicateLetters "ab"      -- "aabb"
test_dups3 = duplicateLetters "Hi!"     -- "HHii!!"



-- Q12
rewriteCond :: (Char -> Bool) -> String -> String
rewriteCond = rewrite

-- Q12 tests
test_rc1 = rewriteCond isVowel "haskell"  -- "haaseelll"
  where isVowel ch = ch `elem` "aeiouAEIOU"
test_rc2 = rewriteCond (divisible_by 3) "ABCDEF"
test_rc3 = rewriteCond (== 'x') "xoxo"    -- "xxoxxo"