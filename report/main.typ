#import "@preview/miage-rapide-tp:0.1.2": *


// 1. Manual Document & Font Setup
#set document(
  title: "Requirements and Software Specification", 
  author: ("Alexandre Faustino", "André Melo", "José Frota"))
  
#set text(font: "Satoshi", lang: "en", size: 12pt)
#set par(justify: true)
#set page(margin: 2.5cm)

// 2. Custom Cover Page (Logos -> Title -> Subtitle)
#align(center)[
  #v(1cm)
  // Logos at the very top
  #grid(
    columns: (1fr, 1fr),
    gutter: 30pt,
    align: center,
    image("assets/Images/dei.png", width: 70%),
    image("assets/Images/fctuc.png", width: 70%),
  )

  #v(3cm)
  #text(size: 26pt, weight: "bold")[Requirements and Software \ Specification]
  
  #v(1cm)
  #text(size: 18pt, fill: gray.darken(40%))[Milestone 2 Report]

  #v(1.5cm)
  // Authors Grid
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 2em,
    align: center,
    [*Alexandre Faustino* \ uc2023233860\@student.uc.pt],
    [*André Melo* \ uc2022213285\@student.uc.pt],
    [*José Gomes* \ uc2022214661\@student.uc.pt]
  )

  #v(1.5cm)
  // Professor Grid - Balanced
  #grid(
    columns: 1,        // Only one column makes them stack
    row-gutter: 1em, // Space between the two names
    align: center,
    [*Professor: Mário Rela, PhD*],
    [mzrela\@dei\.uc\.pt]
  )
  
  #v(1cm)
  #text(size: 12pt)[Academic Year: 2026-2027]
  #v(1cm)
]

#pagebreak()

// 3. Table of Contents
#outline(indent: auto)
#pagebreak()

// 4. Main Content
#set page(numbering: "1")
#counter(page).update(1)

// ==========================================
// General Content
// ==========================================

= Introduction
#include "introduction.typ"

= The Brief


= Story Map
#include "Story_Map/story_map.typ"


#pagebreak()
= Use-Cases
#include "Use_Cases/use_cases.typ"

#pagebreak()
= BDD scenarios
#include "BDD/bdd.typ"


= Domain-Driven Design
#include "Domain_Driven_Design/ddd.typ"

= AI reflection


= Conclusion
