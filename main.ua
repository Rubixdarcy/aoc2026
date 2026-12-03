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
Strip     ← ▽¬+⊃\↧⍜⇌\↧⊸∊"\n\s\t"

# Day 2

# dist ? from to
Dist     ← +1◿6-+1
DayIIPI  ← /+ Dist ↘¯1⊸(⊂0) ⋉ "roygbv" &fras "input/day02.txt"
DayIIPII ← +⊃(/↧⋉"oygbvr"|-5×6⧻) &fras "input/day02.txt"

InIII ← Strip &fras "input/day03.txt"
# DayIIIPI ← ◫(/↧⊡×¯1=1C₂)[4 4] ⊜(=@#)⊸≠@\nInIII
# DayIIIPI  ← /+≡(/+♭◫(/↧⊡×¯1=1C₂) ↯2) ⊙¤ +2⇡-1⊸⧻⊜(=@#)⊸≠@\nInIII

CornerA ← ↯4_2 [0 0 1 0 1 ¯1 0 ¯1]
CornerB ← ↯4_2 [0 0 0 1 1 1 1 0]
Corners ← +⊓(×CornerA|×CornerB)

DayIIIPII ← (
  ⊙¤ +1⇡-1⊸⧻⊜(=@#)⊸≠@\nInIII
  ≡(
    ⊃(∘|&pf $"N = _ ")
    /+≡(/+♭/×≡⬚0↻⊙¤)⊙¤≡Corners ⟜-⊸⇡
    ⊃(∘|&pf $"C = _\n")
  )
  /+
)

DayIIIPII
