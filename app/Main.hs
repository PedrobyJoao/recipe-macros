module Main where

import           Calc
import           Foods

main :: IO ()
main = do printRecipe myHypercaloric 120

printRecipe :: Food -> Int -> IO ()
printRecipe r dose = do
  let d = toDose dose r
  putStrLn $ "Total recipe: \n" ++ prettyPrint r
  putStrLn $ "Dose of " ++ show dose ++ "g: \n" ++ prettyPrint d

myHypercaloric :: Food
myHypercaloric =
      mconcat
        [ scaleFood 10 sweetPotatoFlour
        , scaleFood 5 oatFlour
        , scaleFood 2.5 wholeMilkPowder
        , scaleFood 2.5 peanutFlour
        , scaleFood 2.5 flaxseedMeal
        , scaleFood 2.5 cocoaPowder
        ]
