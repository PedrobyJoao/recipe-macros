module Calc where

data Food = Food
  { kcal    :: Int
  , carb    :: Int
  , protein :: Int
  , fat     :: Int
  , fiber   :: Int
  , grams   :: Int
  } deriving (Eq, Show)

instance Semigroup Food where
  (<>) (Food k1 c1 p1 f1 fi1 g1) (Food k2 c2 p2 f2 fi2 g2) =
    Food (k1 + k2) (c1 + c2) (p1 + p2) (f1 + f2) (fi1 + fi2) (g1 + g2)

instance Monoid Food where
  mempty = Food 0 0 0 0 0 0
  mappend = (<>)

-- given a dosage of `n` grams, return the nutri facts for the food
calcDosage :: Int -> Food -> Food
calcDosage n food = scaleFood scaleBy food
  where
    numDosages = (grams food) `div` n
    scaleBy = (1 / fromIntegral numDosages)

scaleFood :: Double -> Food -> Food
scaleFood n (Food k c p f fi g) =
  let scale x = round (n * fromIntegral x)
  in Food (scale k) (scale c) (scale p) (scale f) (scale fi) (scale g)
