\version "2.24.0"
\include "../template-pre.ly"

melody = \relative c' {
  \clef "blackmensural-c4"
  \melodyDefaults
  \override Score.SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/8)
  %\tempo 4 = 70
  % 1
  c4 c\breve c4 d d a2 \bar "|"
  % 2
  g4 g\breve g4 f a2 \bar "|"
  % 3
  c4 c\breve c4 c c d d c2 \bar "|"
  % 4
  bes4 b\breve b4 b a b b( a) g2 \fine
}

text = \lyricmode {
  % 1
  Prînçipes "Dei, minìstri" "glóriae" di -- ví -- nae,
  % 2
  ductóres "angelórum et custódes" hò -- mi -- num,
  % 3
  pètite "quae nobis utìlia sunt et magnam"
  mi -- se -- ri -- còr -- di -- am,
  % 4
  ùtpote "suprémi dùçes" in -- cor -- por -- e -- ó  _ -- rum.
}

\header {
  title = \markup { \sans \bold "CONDACIUM FERIAE SECUNDAE" }
  opus = \markup { \sans \smallCaps "Modus 5" }
  tagline = #f
}

\include "../template-post.ly"
