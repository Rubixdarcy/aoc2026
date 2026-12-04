# Experimental!

SpaceList ← ⊜⋕⊸≠@\s
NLList    ← ⊜⋕⊸≠@\n
Strip     ← ▽¬+⊃\↧⍜⇌\↧⊸∊"\n\s\t"

┌─╴Day₁
  P₁ ← (
    &fras "input/day01.txt"
    ⊜⋕¬⊸(=@\n)
    ⊕(⊟⊃⧻⊢)⊸⊛
    ⊏⊸⍖
    /×⊡1⍉↙3
  )

  P₂ ← (
    &fras "input/day01.txt"
    ⊜⋕¬⊸(=@\n)
    ⊕(⊟⊃⧻⊢)⊸⊛
    ⍆
    /×⊡1⍉↙3
  )
└─╴

┌─╴Day₂
  # dist ? from to
  Dist ← +1◿6-+1
  P₁   ← /+ Dist ↘¯1⊸(⊂0) ⋉ "roygbv" &fras "input/day02.txt"
  P₂   ← +⊃(/↧⋉"oygbvr"|-5×6⧻) &fras "input/day02.txt"
└─╴

┌─╴Day₃
  In ← (Strip &fras "input/day03.txt")
  P₁ ← (
    ⊜(=@#)⊸≠@\nIn
    ⊙¤ +2⇡-1⊸⧻
    /+ ≡(/+♭◫(/↧⊡×¯1=1C₂) ↯2)
  )

  CornerA ← ↯4_2 [0 0 1 0 1 ¯1 0 ¯1]
  CornerB ← ↯4_2 [0 0 0 1 1 1 1 0]
  Corners ← +⊓(×CornerA|×CornerB)

  P₂ ← (
    ⊙¤ +1⇡-1⊸⧻⊜(=@#)⊸≠@\nIn
    ≡(
      ⊃(∘|&pf $"N = _ ")
      /+≡(/+♭/×≡⬚0↻⊙¤)⊙¤≡Corners ⟜-⊸⇡
      ⊃(∘|&pf $"C = _\n")
    )
    /+
  )
└─╴

┌─╴Day₄
  L  ← "roygbv"
  In ← (Strip &fras "input/day04.txt")
  # match ? length string
  CheckPrefix ← (
    ⊓(⊨ℕ|⊨{𝕌 ∞})
    ↯¤ ◡⋅⧻⇡ # idxs string ? length string
    /↧⊕(≤1⧻◴▽⊸≠@?)
  )
  P₁ ← (
    ⊜□⊸≠@\n In
    ⍚(
      ⊙¤ +1⇡ ⊸⧻
      ≡(CheckPrefix)
      +1⊢⊚
    )
    °□/+
  )
  P₂ ← (
    ▽⊸≠@\n In
    0 1 ⊸⧻
    ⍢⊃(CheckPrefix⋅⊙⋅∘|+1◌|⋅⋅⊙∘) (↥⊓(=0|≤|◌))
    ⋅⊙⋅◌
    -1
  )
└─╴
