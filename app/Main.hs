module Main where

import           Calc
import           Foods

main :: IO ()
main = do print myHypercaloric
          print $ grams myHypercaloric
          print $ calcDosage 120 myHypercaloric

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
