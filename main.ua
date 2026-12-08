# Experimental!

SpaceList ← ⊜⋕⊸≠@\s
NLList    ← ⊜⋕⊸≠@\n
CommaList ← ⊜⋕⊸≠@,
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
    +2⇡-1⊸⧻
    /+≡⌟(/+♭◫(/↧⊡×¯1=1C₂) ↯2)
  )

  CornerA ← ↯4_2 [0 0 1 0 1 ¯1 0 ¯1]
  CornerB ← ↯4_2 [0 0 0 1 1 1 1 0]
  Corners ← +⊓(×CornerA|×CornerB)

  P₂ ← (
    +1⇡-1⊸⧻⊜(=@#)⊸≠@\nIn
    /+≡⌟(
      ⊸(&pf $"N = _ ")
      /+≡⌟(/+♭/×≡⌟⬚0↻)≡Corners ⟜-⊸⇡
      ⊸(&pf $"C = _\n")
    )
  )
└─╴

┌─╴Day₄
  In ← (Strip &fras "input/day04.txt")
  # match ? length string
  CheckPrefix ← (
    ⊓(⊨ℕ|⊨{𝕌 ∞})
    ↯¤ ◡⋅⧻⇡ # idxs string ? length string
    /↧⊕(≤1⧻◴▽⊸≠@?)
  )
  P₁ ← (
    ⊜□⊸≠@\n In
    /+≡◇(
      +1⇡ ⊸⧻
      ≡⌟(CheckPrefix)
      +1⊢⊚
    )
  )
  P₂ ← (
    ▽⊸≠@\n In
    ⊙◌ ⍢(+1⊙∘|×⊃(¬CheckPrefix|>⊙⧻)) 1
  )
└─╴

┌─╴Op ~ Eval Parse
  |App {N}
  |Mul {N}
  |Div {N}
  |Rep {A B}
  |Oct
  |Bksp

  # op ? bracketed
  Parse ← ⍡(
    Oct ⍩°$"[oct]"
  | Bksp ⍩°$"[bksp]"
  | Mul ⋕ ⍩°$"[*_]"
  | Div ⋕ ⍩°$"[/_]"
  | Rep ∩⋕ ⍩°$"[_->_]"
  | App⋕ ⍩°$"[_]"
  )

  Replace ↚ (
    ⊃(⊙⋅∘|⋅∘)
    ⍜▽(↯⧻) ⊸=
  )
  ConvertOct ↚ ⋕ +@0 ⊂0 ◌ ⍢(⊙⊂⊃(⌊÷8|◿8)|⊸>0) ⊙[]
  # result ? op n
  Eval ← (
    ⍡(+⊙(×10) ⍩°App
    | × ⍩°Mul
    | ⌊÷ ⍩°Div
    | ⋕+@0Replace⊙⊙(-@0°⋕)⍩°Rep
    | ConvertOct ⍩°Oct
    | ⌊÷10⍩°Bksp
    | ¯∞ ⋅◌ ?
    )
  )

└─╴

┌─╴Day₅
  In ← (Strip &fras "input/day05_sample.txt")
  P₁ ← (
    ⊜(□Parse) ⊸≠@\s In
    /+ ◴ ≡◇(∧◇Eval ⊙0) /◇⊂ ≡⌟(□≡□⧅(1⋅◌)) +1⇡3
  )

  # neighbours ? n ops
  FindNs ← ▽⊸<10000 ◴≡˜◇Eval
  ~GraphIter {
    N ← 0
    Ns ← []
    Closed
    Open
    Ops
  } (
    °⊸N ⊸(⊢Open)
    ⍜Closed(˜(insert˙⊙∘))⟜N
    ⍜Open(˜remove)⟜N
    °⊸Ns FindNs ⊸(⊃(N|Ops))
    ⍜Ns(▽¬⤚≡⌟has)⟜Closed
    ⍜Open(˜∧(insert˙⊙∘))⟜Ns
    ⊃(Closed|Open|Ops)
  )
  P₂ ← (
    ⊜(□Parse) ⊸≠@\s In
    map[][] map[0][0]
    ⍢GraphIter (>0⧻◌)
    ⊙◌
    /+
  )
└─╴

┌─╴Day₆
  In ← (⊜(⊓{⋕|CommaList}°$"_-_") ⊸≠@\n Strip &fras "input/day06.txt")

  P₁ ← (
    ⊙[] ⊂⊸⍜⍉↻₁ /◇⊂≡(□≡⊂ °{⊙∘}) In
    ⍢(|2.2
      ⊚+⊃=₂=₃⊸⊕(⧻)⊸(⊢⍉)
      ⊃(∘|⊂⋅⊙⋅∘)◡(▽¬⊸≡⌞(/↥∊))
    )(>0⧻⊙◌)
    ◌
    +1⊢⊚¬˜∊+1⇡⊸/↥
  )

  # neigbours ? neigbourRows n
  Ns ← ▽=⊃(⋅∘|⊢|⊣)

  # dist ? edges src dest
  Dist ← (
    ⊃(⋅∘|⊙⋅∘)
    -1⧻⊢ path(˜Ns)(=⊙⋅∘)
  )
  # pairs ? n
  Circ ← ♭₂ ⊞× C₂ ⍉⊟⟜-⊸(⇡+1)

  Ids ← [1 2 3]
  # Coords ← [11_20 10_22 12_20]
  # Target ← 7
  Coords ← [47_30 29_59 56_35]
  Target ← 2026

  P₂ ← (
    ⍉⊂⊸⍜⍉↻₁ /◇⊂≡(□≡⊂ °{⊙∘}) In
    ≡⌞₂Dist ⊙(Target Ids)
    ▽×⊃(∊⊙⋅∘|∊⋅⊙∘|⋅⋅∘) °{⊙⊙∘} ≡(□◇⧋+)Coords≡(□Circ)
  )
└─╴

┌─╴Day₈
  ~I {S O L}
  In ← I⊓(°□)(∩⋕)⊢₃ ⊜(□◌°$"_: _")⊸≠@\n Strip &fras "input/day08.txt"
  P₁ ← (
    1 ⊸⊃(+1+⊃I.O I.L|I.S) In
    ⋅⋅∘ ⍢(⊃(+1⊙⊙◌|˜⊂⇌⊸⊏+-1⟜⇡⊙⋅∘)|<⊙⧻◌)
    ⊏◡(+⊃(-1 I.O|⇡ I.L) ◌)
  )

  Down ← ÷2 -1 √ +1 ×8
  Up   ← ÷2×⊸+1
  # Nnew Size ? N Size
  Calc   ← ˜- ⊓(×2|-) ⟜Up ⊸(⌊Down) ⊸˜-
  Offset ← 100000000000000
  P₂ ← (
    ⊃(+⊃(+Offset-1I.O|⇡I.L)|⧻I.S|I.S) In
    ≡⌟₂(⊏⊙⋅∘⍢(Calc|≤))
  )
└─╴
