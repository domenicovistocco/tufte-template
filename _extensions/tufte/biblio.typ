$if(sansfont)$
#let sansfont = ($for(sansfont)$"$sansfont$",$endfor$)
$else$
#let sansfont = ("Gill Sans MT", "Gill Sans", "TeX Gyre Heros", "Noto Sans")
$endif$

$if(citations)$
$if(bibliography)$
#heading(level: 1, numbering: none, [$if(reference-section-title)$$reference-section-title$$else$#tufte-term("$if(lang)$$lang$$else$en$endif$", "references")$endif$])
#show bibliography: set text(font: sansfont)
#show bibliography: set par(justify: false)
#set bibliography(title: none)

$if(csl)$

#set bibliography(style: "$csl$")
$elseif(bibliographystyle)$

#set bibliography(style: "$bibliographystyle$")
$endif$
$if(bibliography)$

#bibliography($for(bibliography)$"$bibliography$"$sep$,$endfor$)
$endif$
$endif$
$endif$
