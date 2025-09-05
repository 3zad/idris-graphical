import IdrisGL
import IdrisGL.Color

scale : Double
scale = 1.0

font : String
font = "FreeSerif.ttf"

title : Picture
title = SolidText "Test text" 
            50 font (MkCoor 390 0) (MkRGB 230 230 230) TS_BOLD TH_NORMAL 0

static : Picture
static = Pictures [
    Rectangle (MkRect 50 50 5 600) (MkRGB 255 255 255) True, 
    Rectangle (MkRect 50 50 5 600) (MkRGB 255 255 255) True
]


text : Picture
text = Pictures [title]

scene : Picture
scene = Pictures [
    title,
    static
]

main : IO ()
main = display 
    (InWindow "Text" (MkRect 30 50 720 720))          -- window settings
    (MkRGB 43 43 43)                                  -- background color
    scene