#import "@preview/minimal-note:0.10.1": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#let color_regular = rgb("#3898d4")
#let color_hard = rgb("#d1495b")

#let Grp = math.bold("Grp")
#let Ab = math.bold("Ab")
#let Set = math.bold("Set")
#let Hom = math.op("Hom")
#let subgroup = text[\u{22B4}]

#let (injlim, projlim) = {
  let factory = arrowsym => context {
    let size = measure[lim].width
    let arrow = pad(top: -1em, math.stretch(math.script(arrowsym), size: size))
    math.attach(math.limits[lim], b: arrow)
  }
  (sym.arrow.r, sym.arrow.l).map(factory).map(math.op.with(limits: true))
}

#let colim = math.limits(injlim)
#let lim = math.limits(projlim)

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
          fill: if hard { color_hard } else { color_regular },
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

#set text(size: 10.5pt, lang: "ru")
#set par(justify: true, leading: 0.65em)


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
      paint: if hard { color_hard } else { color_regular },
      thickness: 2pt,
    ),
  ),
  breakable: false,
)[
  *Задача #num: (#src)* #body
]

#task("0.4", "Теорема о поточечных пределах", hard: true)[
  Пусть категория $cal(C)$ полна (имеет все малые пределы). Пусть $I$ — малая категория и $F: I -> [cal(D), cal(C)]$ — диаграмма функторов, $i |-> F_i$.
  Зададим поточечный кандидат в предел $L: cal(D) -> cal(C)$ формулой $L(d) := lim_(i in I) F_i (d)$.
  + Для стрелки $f: d -> d'$ в $cal(D)$ постройте стрелку $L(f): L(d) -> L(d')$ с помощью универсального свойства предела в $cal(C)$ и проверьте функториальность $L$.
  + Докажите, что построенный функтор $L$ вместе с поточечными проекциями $pi_i: L => F_i$ является пределом диаграммы $F$ в $[cal(D), cal(C)]$:
    $ lim_(i in I) F_i tilde.equiv L. $
]

#solution("0.4", hard: true)[
  == Пункт 1

  Покажем, что $L(d)$ является конусом над $F_i (d')$.
  
  Пусть $alpha^i_j: F_i ==> F_j$ --- естественное преобразование. Имеем коммутативную диаграмму:
  #figure()[
    #align(center, diagram({
      node((-1, -1), [$F_i (d)$])
      node((-1, 3), [$F_j (d)$])
      node((2, -1), [$F_i (d')$])
      node((2, 3), [$F_j (d')$])
      node((-4, 1), [$lim_(i in I) F_i (d')$])
      node((-6, 1), [$lim_(i in I) F_i (d)$])

      edge((-1, -1), (2, -1), [$F_i (f)$], label-side: left, "->")
      edge((-1, 3), (2, 3), [$F_j (f)$], label-side: right, "->")
      edge((-1, -1), (-1, 3), [$(alpha^i_j)_d$], label-side: right, "->")
      edge((2, -1), (2, 3), [$(alpha^i_j)_(d')$], label-side: left, "->")
      edge((-4, 1), (2, 3), [$(pi_j)_(d')$], label-side: right, label-pos: 0.2, "->")
      edge((-4, 1), (2, -1), [$(pi_i)_(d')$], label-side: left, label-pos: 0.2, "->")
      edge((-6, 1), (-1, 3), [$(pi_j)_d$], label-side: right, "->")
      edge((-6, 1), (-1, -1), [$(pi_i)_d$], label-side: left, "->")
    }))
  ]

  Положим $q_i := F_i (f) compose (pi_i)_d$ и проверим, что это конус:
  $ q_j =^? (alpha^i_j)_(d') compose q_i $
  Перепишем по определению:
  $ F_j (f) compose (pi_j)_d =^? (alpha^i_j)_d' compose F_i (f) compose (pi_i)_d $
  Так как $alpha^i_j$ --- естественное преобразование, имеем равенство $ (alpha^i_j)_(d') compose F_i (f) = F_j (f) compose (alpha^i_j)_d$. Так как $pi_i$ --- конус, имеем равенство $(alpha^i_j)_d compose (pi_i)_d = (pi_j)_d$. Тогда
  $ (alpha^i_j)_d' compose F_i (f) compose (pi_i)_d = F_j (f) compose (pi_j)_d $
  Тогда $q_i$ --- конус.

  Так как $lim_(i in I) F_i (d')$ --- предел, существует единственное отображение $theta: lim_(i in I) F_i (d) -> lim_(i in I) F_i (d')$, которое положим за $L(f)$.

  Проверим функториальность.
  1. $L(id_d) =^? id_(L(d))$. Проверим, что $id_(L(d))$ удовлетворяет условию конуса:
  $ (pi_i)_d compose id_(L(d)) = (pi_)_d = id_(F_i (d)) compose (pi_i)_(d) = F_i (id_d) compose (pi_i)_d $
  Тогда, в силу единственности, $L(id_d) = id_(L(d))$.
  2. Пусть $f: d -> d', g: d' -> d''$, $L(g compose f) =^? L(g) compose L(f)$. Проверим условие конуса для композиции:
  $ (pi_i)_(d'') compose L(g) compose L(f) = F_i (g) compose (pi_i)_(d') compose L(f) = F_i (g) compose F_i (f) compose (pi_i)_d $
  Тогда, в силу единственности, имеем $L(g  compose f) = L(g) compose L(f)$.

  == Пункт 2

  Пусть есть другой конус $L', p_i: L' ==> F_i$. Существует ли единственное $theta: L' ==> L$, делающее диаграмму коммутативной?
  #figure[
    #align(center, diagram({
      node((-6, 0), [$F_i$])
      node((-6, 4), [$F_j$])
      node((-4, 2), [$L$])
      node((-2, 2), [$L'$])
      edge((-4, 2), (-6, 0), [$pi_i$], label-side: right, label-pos: 0.3, "=>")
      edge((-4, 2), (-6, 4), [$pi_j$], label-side: left, label-pos: 0.3, "=>")
      edge((-6, 0), (-6, 4), [$alpha^i_j$], label-side: right, "=>")
      edge((-2, 2), (-6, 4), [$p_j$], label-side: left, "=>")
      edge((-2, 2), (-6, 0), [$p_i$], label-side: right, "=>")
      edge((-2, 2), (-4, 2), [$exists ! theta$], label-side: right, "=>")
    }))
  ]

  Поточечно такое $theta_d$ существует и оно единственно, т.к. $L(d)$ --- предел в $cal(C)$:
  #figure[
    #align(center, diagram({
	node((-6, 0), [$F_i (d)$])
	node((-6, 4), [$F_j (d)$])
	node((-4, 2), [$lim_(i in I) F_i (d)$])
	node((-2, 2), [$L' (d)$])
	edge((-4, 2), (-6, 0), [$(pi_i)_d$], label-side: left, label-pos: 0.3, "->")
	edge((-4, 2), (-6, 4), [$(pi_j)_d$], label-side: right, label-pos: 0.3, "->")
	edge((-6, 0), (-6, 4), [$(alpha^i_j)_d$], label-side: right, "->")
	edge((-2, 2), (-6, 4), [$(p_j)_d$], label-side: left, "->")
	edge((-2, 2), (-6, 0), [$(p_i)_d$], label-side: right, "->")
	edge((-2, 2), (-4, 2), [$theta_d$], label-side: right, "-->")
}))
  ]

  Проверим, что ${theta_d: L'(d) -> lim_(i in I) F_i (d)}_(d in cal(D))$ --- естественное преобразование, вычислив композицию с $(pi_i)_(d')$:
  $ (pi_i)_(d') compose L(f) compose theta_d = (pi_i)_(d') compose theta_(d') compose L'(f) $

    - *Левая часть*. Знаем, что $(pi_i)_(d') compose L(f) = q_i = F_i (f) compose (pi_i)_d$. Также $(pi_i)_d compose theta_d = (p_i)_d$. Тогда
    $ (pi_i)_(d') compose L(f) compose theta_d = F_i (f) compose (p_i)_(d) $
    - *Правая часть*. Знаем, что $(pi_i)_(d') compose theta_(d') = (p_i)_(d')$. Также $(p_i)_(d') compose L' (f) = F_i (f) compose (p_i)_(d)$.

    Тогда левая и правая части совпадают, а значит $theta: L' ==> L$ --- естественное преобразование, а в силу единственности каждой отдельной $theta_d$ само преобразование также единственно.

    Тогда $L$ --- предел и тогда $L tilde.equiv lim_(i in I) F_i$
]
