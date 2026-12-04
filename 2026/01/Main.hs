import Data.List
import Data.Ord

frequencies :: [Int] -> [(Int, Int)]
frequencies xs =
    map (\g -> (head g, length g)) (group (sort xs))

topFrequent :: (Int -> Int -> Ordering) -> [Int] -> [(Int, Int)]
topFrequent cmp xs = take 3 (sortBy (\a b -> cmp (snd a) (snd b)) (frequencies xs))

mostFrequent = topFrequent (flip compare)
leastFrequent = topFrequent compare

frequencyProduct :: ([Int] -> [(Int, Int)]) -> [Int] -> Int

frequencyProduct frequencyFunc = product . map fst . frequencyFunc

leastProduct = frequencyProduct leastFrequent
mostProduct = frequencyProduct mostFrequent


main :: IO ()
main = do
    input <- getContents
    let ids = map read (lines input) :: [Int]
    print (mostProduct ids)
    print (leastProduct ids)