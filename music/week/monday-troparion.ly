\version "2.24.0"
\include "../template-pre.ly"

melody = \relative c' {
  \clef "blackmensural-c4"
  \melodyDefaults
  \override Score.SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/8)
  %\tempo 4 = 70
  % 1
  d4\tenuto d d d\breve d4 c e d2 \bar "|"
  % 2
  c4 c c c c\breve c4 b\tenuto a2 \bar "|"
  % 3
  d4 d\breve d4 d e f d2 \bar "|"
  % 4
  c4 c c c\breve c4 c c( d\tenuto) d d2 \bar "|"
  % 5
  d4 d d d d d\breve d4 c\tenuto e d2 \bar "|"
  % 6
  c4 c c c\breve c4 b a2 \bar "|"
  % 7
  d4 d\breve d4 d e\tenuto f d2 \bar "|"
  %8
  c4 c c\breve c4 c c c b\tenuto( g) a2 \fine
}

text = \lyricmode {
  % 1
  Prîn -- çi -- pes "militiárum" coe -- lès -- ti -- um,
  % 2
  dep -- re -- cá -- mur "vos, ipsi" in -- dìg -- ni
  % 3
  ut "vestris deprecatiónibus" çir -- cum -- dé -- tis nos
  % 4
  a -- lá -- rum "velamènto immateriális" ves -- trae gló _ -- ri -- ae,
  % 5
  cus -- to -- di -- èn -- tes "qui ante vos" pro -- cì -- di -- mus,
  % 6
  in -- stàn -- ter "ètiam" cla -- má -- mus:
  % 7
  «De "perículis" li -- be -- rá -- te nos,»
  % 8
  tàm -- quam "supernárum" duc -- tór -- es vir -- tú _ -- tum.
}

\header {
  title = \markup { \sans \bold "TROPARIUM FERIAE SECUNDAE" }
  opus = \markup { \sans \smallCaps "Modus 7" }
  tagline = #f
}

\include "../template-post.ly"
