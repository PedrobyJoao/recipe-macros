This is just a helper for my daily life.

## How to use

CLI? No.

It's just faster to simply edit the `Main.hs`,
writing your recipe and then just print the macros info.

You can find some constants (and add your own) in `src.Foods`

### Example

Constants are based on a 100g serving.

```hs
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
```

And then using `prettyPrint` from `src.Calc`, we get something like:  
(btw, see `app.Main.hs` for more info)

```
Total recipe:
-------------------
Weight: 2.500 kg

Calories: 9904 kcal
Carbs: 1547 g
Proteins: 332 g
Fat: 332 g
Fiber: 299 g
-------------------

Serving size: 125
-------------------
Weight: 0.125 kg

Calories: 495 kcal
Carbs: 77 g
Proteins: 17 g
Fat: 17 g
Fiber: 15 g
-------------------
```
