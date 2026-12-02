DayIPI ← (
  &fras "input/day01.txt"
  ⊜⋕¬⊸(=@\n)
  ⊕(⊟⊃⧻⊢)⊸⊛
  ⊏⊸⍖
  /×⊡1⍉↙3
)

DayIPII ← (
  &fras "input/day01.txt"
  ⊜⋕¬⊸(=@\n)
  ⊕(⊟⊃⧻⊢)⊸⊛
  ⍆
  /×⊡1⍉↙3
)

SpaceList ← ⊜⋕⊸≠@\s
NLList    ← ⊜⋕⊸≠@\n

# Day 2

# dist ? from to
Dist     ← +1◿6-+1
DayIIPI  ← /+ Dist ↘¯1⊸(⊂0) ⊗ "roygbv" &fras "input/day02.txt"
DayIIPII ← +⊃(/↧⊗"oygbvr"|-5×6⧻) &fras "input/day02.txt"
