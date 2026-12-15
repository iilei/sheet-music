\version "2.24.3"

\header {
  title = "Song from a Secret Garden"
  subtitle = "Leichte Stufe – Violine und Klavier"
  composer = "Rolf Løvland"
  arranger = "Ken Lila Ashanti"
  tagline = ##f
}

global = {
  \key e \minor
  \time 4/4
}

\paper {
  property-defaults.fonts.music = "emmentaler"
  property-defaults.fonts.serif = "TeXGyre Schola"
  #(set-paper-size "a4")
}

% Define reusable color variables
% red     = #(rgb-color 1.0 0.0 0.0)
% blue    = #(rgb-color 0.0 0.0 1.0)
% green   = #(rgb-color 0.0 0.6 0.0)
% magenta = #(rgb-color 1.0 0.0 1.0)
% orange  = #(rgb-color 1.0 0.5 0.0)
% cyan    = #(rgb-color 0.0 1.0 1.0)
% purple  = #(rgb-color 0.6 0.0 0.6)


barA = { g4.(fis8) g2 }
barAwithMp = { g4.\mp(fis8) g2 }
barB = { g8(a) fis(e) fis2 }
barC = { fis8(g) e(d) e4.(d8) }
barD = { b2 \> r8 \! b( \<- \upbow e[fis]) \! }
barEAwithMf = { e4.-2\mf e8 e(fis-3) \glissando d-3(c)}
barF = { d2 r8 fis,8\noBeam \upbow (g b) }
barG = { g8(a-1) fis-3(e) fis2 }
barH = { g4. (fis8) g2 }
barHwithMp = { g4. \mp (fis8) g2 }

violin = \relative c' {
  \global
  \numericTimeSignature
  \tempo \markup \small { \italic"Largo (broad and slow)" } 4 = 56

  \partial 8*3 r8 r4 \barNumberCheck 1
  R1
  R1
  R1
  r2 r8 b( \upbow e[fis]) \mp
  \break
  \barA
  \barB
  \barC
  \barD
  \break
  \barAwithMp
  \barB
  \barC
  e2 r8 fis8-2 \<- \glissando \downbow g8-1( [d'-1]) \!
  \break
  \barEAwithMf
  \barF
  c4. \downbow c8  c(d) b(a)
  b2 r8 fis8-2 \downbow g8-1( [d'-1])
  \break
  e4.-2 e8 e(fis-3) \glissando d-3(cis)
  d2 d8(e) c!8(b)
  c4. c8 c(d) \> b(a)
  \after 2 ^\markup{\italic rit. }  b2  r8 \! b \noBeam e-0(fis)
  \break
  \once \override Score.MetronomeMark.X-offset = #5
  \tempo "a tempo"
  g4. \mp (fis8) g2
  \barG
  fis8(g) e-0( \glissando d-1) e4.-2 (d8)
  b2-3 r8 b8-3( \upbow e-2 fis-3)
  \break
  g4. (fis8) g2
  \barG
  fis8(g) e( d-1) e4.-2 \> (d8-1)
  e2  r2 \!

  \pageBreak

  R1
  R1
  R1
  R1
  R1
  \break
  R1
  R1

  r2 ^\markup{\italic rit. } r8 b,( \upbow e[fis])
  \barHwithMp
  \break
  \barB
  \barC

  b2 r8 b( \upbow e[fis])
  \barH
  \break
  \barB
  fis8(g) e(d) e4.\> (d8)
  e2^\markup{\italic rit. } r2 \!
  R1
  R1
  \bar "|."
}

\score {
  \new Staff \with {
    instrumentName = "Violin"
    midiInstrument = "violin"
  } \violin
  \layout { }
  \midi {
    \tempo 4=56
  }
}
