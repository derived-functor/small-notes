#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2cm),
  footer: context align(
    center,
    text(size: 9pt, fill: luma(100))[
      Стр. #counter(page).display() из #counter(page).final().first()
    ],
  ),
)

#set text(size: 10.5pt, lang: "ru", font: "New Computer Modern")
#set par(justify: true, leading: 0.65em)

#let color-regular = rgb("#3898d4")
#let color-hard = rgb("#d1495b")

#let section(title) = {
  v(0.6em)
  text(size: 11.5pt, weight: "bold")[#title]
  v(0.2em)
}

#let task(num, src, hard: false, body) = block(
  width: 100%,
  inset: (left: 8pt, y: 2pt),
  below: 0.9em,
  stroke: (
    left: (
      paint: if hard { color-hard } else { color-regular },
      thickness: 2pt,
    ),
  ),
  breakable: false,
)[
  *Задача #num: (#src)* #body
]

#let solution(num, hard: false, body) = {
  block(
    width: 100%,
    above: 0.5em,
    below: 0.35em,
    inset: (x: 0pt, y: 2pt),
    sticky: true,
    grid(
      columns: (auto, 1fr),
      gutter: 0.6em,
      align(horizon)[
        #box(
          width: 2.5pt,
          height: 8.5pt,
          fill: if hard { color-hard } else { color-regular },
          baseline: 1pt,
        )
        #h(0.3em)
        #text(size: 9.5pt, weight: "bold", fill: luma(55))[Решение задачи #num]
      ],
      align(horizon)[#line(length: 100%, stroke: 0.6pt + luma(85))],
    ),
  )
  body
}

#task(3, "Шейнман, лист 1, пункт 8")[
  Подмножество $U subset.eq RR$ называется _открытым_, если оно представляется в виде объединения интервалов.
  #enum(
    [Докажите, что объединение $union.big_(alpha in A) U_alpha$ произвольного семейства открытых множеств открыто в $RR$.],
    [Докажите, что пересечение $inter.big_(i=1)^n U_i$ конечного числа открытых множеств открыто в $RR$.],
    [Приведите пример счётного семейства открытых множеств, пересечение которого не является открытым.],
  )
]

#solution(3)[
  + Пусть $union.big_(alpha in A)U_alpha = union.big_(alpha in A) (union.big_(i_alpha in I) (a_(i_alpha), b_(i_alpha)))$. Покажем, что
    $ union.big_(alpha in A) U_alpha = union.big_((alpha, i_alpha) in A times I) (a_(i_alpha), b_(i_alpha)) $
    Если $x in union.big_(alpha in A) U_alpha$, то существует такое $alpha in A$ и существует такое $i_alpha in I$, что $x in (a_i_alpha, b_i_alpha)$.
    Другими словами существует такая пара $(alpha, i_alpha) in A times I$, что $x in (a_i_alpha, b_i_alpha)$, что соответствует правой части равенства.
    
    Тогда $union.big_(alpha in A) U_alpha$ открыто.
  + Пусть $U = union.big_(i in I) (a_i, b_i), V = union.big_(j in J) (c_j, d_j)$. Покажем, что $ U inter V = union.big_((i,j) in I times J) (a_i, b_i) inter (c_j, d_j) $
    Если $x in U inter V$, то существует $x in (a_i, b_i)$ и существует $j in J$ такое, что $x in (c_j, d_j)$. Другими словами существует такая пара индексов $(i,j) in I times J$, что $x in (a_i, b_i) inter (c_j, d_j)$.

    По определению:
    $ (a_i, b_i) inter (c_j, d_j) = cases(
      (max(a_i, c_j), min(b_i, d_j)) ", если " max(a_i, c_j) < min(b_i, d_j),
      nothing ", если " max(a_i, c_j) >= min(b_i, d_j)
    ) $

    Положим $ K := (i, j) in I times J | max(a_i, c_j) < min(b_i, d_j) $
    и для любого $k in K$ положим $a_k := max(a_i, c_j), b_k := min(b_i, d_j)$. Тогда
    $ U inter V = union.big_(k in K) (a_k, b_k) "- открыто" $

    Докажем это для любого $n in NN$ по индукции
    - _База_. $n=1$: $U_1$ открыто по условию.
    - _Предположение_. Пусть для $n=k$ множество $inter.big_(i=1)^k U_i$ открыто.
    - _Шаг_. Докажем для $n = k + 1$:
      $ inter.big_(i=1)^(k+1) U_i = underbrace((inter.big_(i=1)^k U_i), "открыто") inter underbrace(U_(k+1), "открыто") $
      Тогда и $inter.big_(i=1)^(k+1) U_i$ открыто.

    Тогда это верно для любого $n in NN$.

  + $U_n := (-1/n, 1/n)$:
    $ inter.big_(i=1)^infinity U_i = {0} "- замкнуто" $
]
