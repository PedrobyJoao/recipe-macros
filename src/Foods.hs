module Foods where

import           Calc

-- * Some food constants (per 100 g) *

sweetPotatoFlour :: Food
sweetPotatoFlour = Food { kcal = 360, carb = 84, protein = 5, fat = 1, fiber
= 8 , grams = 100}

wholeMilkPowder :: Food
wholeMilkPowder = Food { kcal = 489, carb = 38, protein = 25, fat = 26, fiber
= 0, grams = 100 }

peanutFlour :: Food
peanutFlour = Food { kcal = 625, carb = 37, protein = 24, fat = 45, fiber = 8
, grams = 100}

flaxseedMeal :: Food
flaxseedMeal = Food { kcal = 496, carb = 42, protein = 14, fat = 31, fiber =
33, grams = 100 }

cocoaPowder :: Food
cocoaPowder = Food { kcal = 228, carb = 58, protein = 20, fat = 13, fiber =
33, grams = 100 }

oatFlour :: Food
oatFlour = Food { kcal = 342, carb = 54, protein = 15, fat = 7, fiber = 7, grams = 100 }
