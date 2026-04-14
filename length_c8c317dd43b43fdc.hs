-- 递归函数计算列表长度
myLength :: [a] -> Int
myLength [] = 0
myLength (_:xs) = 1 + myLength xs

-- 示例用法
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5]
    putStrLn $ "列表: " ++ show testList
    putStrLn $ "长度: " ++ show (myLength testList)
