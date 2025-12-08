\version "2.24.3"

\header {
  title = "Drowsy Maggie"
  arranger = "Trad. Irish"
}

global = {
  \key g \major
  \time 2/2
}

barA =  { e b'8 e, d' e, b'( e,) }
barB =  { e4 b'8 e, a fis d( fis) }
barC = { b' a b cis d a fis d }
barD = { b' a b cis d a fis a }
barE = {d4 fis8[ d] cis4 e8[ cis]}
barF = { d8 e fis g a fis g e }
barG = { a( a,) g' a, fis' a, e'(a,)  }

violin = \relative c' {
  \global
  \repeat volta 2 {
    \barA
    \barB
    \barA
    \barC
    \barA
    \barB
    \barA
    \barD
    \barE
    \barF
    \barE
    \barF
    \barG
    \relative c' {
      \barC
    } 
  } \mark \markup { \italic "repeat ad lib." }
    \barA
    \barB
    \barA
    \barC
    \barA
    \barB
    \barA
    \barC
    e2. r4
    \bar ":|."
}

\score {
  \new Staff \with {
    instrumentName = "Violin"
    midiInstrument = "violin"
  } \violin
  \layout { }
  \midi {
    \tempo 4=100
  }
}
