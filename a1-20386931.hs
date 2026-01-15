-- Q1: Squares
isSquare :: Int -> Int -> Bool
isSquare x y = (x * x == y) || (y * y == x)

-- Q2: Countdown
countdown :: Int -> [Int]
countdown 0 = [0]
countdown n = n : countdown (n - 1)

-- Q3: Repeat String
repeatString :: String -> Int -> String
repeatString s n
  | n <= 0    = ""
  | otherwise = s ++ repeatString s (n - 1)

-- Q5a: Final Price
finalPrice :: Double -> Double
finalPrice price = (price - 5) * 1.10

-- Q5b: Shipping Cost
shippingCost :: Double -> Bool -> Double
shippingCost weight express =
    let base = 5.0
        cost = base + weight * 1.2
    in if express then cost + 10.0 else cost


-- Q4.1: Steps
-- (\x -> x + 2) (3 * 2)
-- (3 * 2) + 2
-- 6 + 2
-- 8
--
-- Q4.2: steps
-- (\f -> f 4) (\y -> y 3)
-- (\y -> y * 3) 4
-- 4 * 3
-- 12
--
-- Q4.3: Steps
-- (\a b -> a + b) 10
-- (\b -> 10 + b)
