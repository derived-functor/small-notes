#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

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

#let Aut = math.op("Aut")
#let Sym = math.op("Sym")

#let Set = math.bold("Set")
#let Grp = math.bold("Grp")
#let Ab = math.bold("Ab")

#let Fab = $F^"ab"$
#let amalg = math.class("binary", sym.product.co)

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

#task(6, "Aluffi, II.5.4", hard: true)[
  В «конкретной» конструкции свободных групп слова можно сокращать, выполняя сокращения в произвольном порядке; используемый в тексте процесс «элементарных редукций» (то есть слева направо) — лишь одна из возможностей. Докажите, что результат последовательного выполнения сокращений над словом не зависит от порядка, в котором производятся сокращения. Выведите отсюда ассоциативность произведения в $F(A)$.
]

#solution(6, hard: true)[
  == Независимость от порядка

  Пусть $r: W(A) -> W(A)$ --- элементарная редукция, $R := r^(floor.l n/2 floor.r)$ --- редукция, $w in W(A)$ --- слово.
  
  Слово $w$ является набором букв $(a_1, ..., a_n)$, сокращение на индексе $i$ означает, что $a_(i+1) = a_i^(-1)$.
  Пусть есть сокращения на индексах $i, j$ и, не умаляя общности, $i < j$. Тогда имеется два случая:
  + $j = i + 1$. Тогда такое сокращение выглядит как $x x^(-1) x$. Тогда любые редукции приведут к $x$.
  + $j >= i + 2$. Тогда сокращения выглядят так: $u(x x^(-1))v(y y^(-1))z$. В этом случае сокращение может произойти двумя путями:
  $ w mapsto w_1 := u v (y y^(-1)) z quad w mapsto w_2 := u (x x^(-1)) v z $

  Тогда существует $w' in W(A)$, к которому можно привести $w_1, w_2$ не более чем за один шаг:
  #align(center, diagram({
    node((0, -1), [$w$])
    node((-1, 1), [$w_1$])
    node((1, 1), [$w_2$])
    node((0, 3), [$w'$])
    edge((0, -1), (-1, 1), "|->")
    edge((0, -1), (1, 1), "|->")
    edge((1, 1), (0, 3), "|->")
    edge((-1, 1), (0, 3), "|->")
  }))

  Теперь индукцией по длине слова $cal(L)(w)$ покажем, что если есть два пути сокращения $w$
  $ w mapsto w_1 mapsto ... mapsto u $
  $ w mapsto w_2 mapsto ... mapsto v $
  то $u = v$.

  _База_. Если $cal(L)(w) = 0$ или $cal(L)(w) = 1$, то сокращать нечего и $u = v = w$.
  _Предположение_. Пусть для всех слов длины меньшей $cal(L)(w)$ существует единственное конечное сокращение.
  _Шаг_. Предположение применимо к $w_1, w_2$, т.к. они короче $w$. Для них есть общее слово $w'$, к которому можно придти не более чем за 1 шаг. Тогда $ w' mapsto ... mapsto z, $ где $z$ нескоратимо.

  Тогда
  $ w_1 mapsto ... mapsto u $
  $ w_1 mapsto w' mapsto ... mapsto z $
  В таком случае $u = z$.

  С другой стороны
  $ w_2 mapsto ... mapsto v $
  $ w_2 mapsto w' mapsto ... mapsto z $
  В таком случае $v = z$.

  Но тогда $u = v = z$. Что и требовалось доказать.

  == Ассоциативность

  Пусть $x, y, z in F(A)$. Рассмотрим первую группировку скобок:
  $ (x y) z = R(R(x y) z) $
  Так как редукция не зависит от порядка выполнения, то $R(R(x y) z) = R(x y z)$.
  Аналогично $x (y z) = R(x y z)$. Тогда умножение в $F(A)$ ассоциативно.
]

#task(8, "Aluffi, II.5.6–5.7")[
  Докажите, что группа $F({x, y})$ является копроизведением $ZZ ast.op ZZ$ группы $ZZ$ с собой в категории $Grp$. Обобщите этот результат на свободные группы $F({x_1, dots, x_n})$ (как $n$-кратное копроизведение $ZZ ast.op dots.h.c ast.op ZZ$ в $Grp$) и на свободные _абелевы_ группы $Fab ({x_1, dots, x_n})$ (в категории $Ab$). _(Подсказка: при аккуратном прочтении универсальное свойство одного объекта переходит в универсальное свойство другого.)_
]

#solution(8)[
  == Изоморфизм $F({x,y}$ и $ZZ ast.op ZZ$.
  Покажем, что $F({x,y})$ удовлетворяет свойствам копроизведения $ZZ product.co ZZ$.

  Определим канонические копроекции как $i_1 (1) = x, i_2 (1) = y$. Пусть есть группа $G$ и морфизмы $j_1: ZZ -> G, j_2: ZZ -> G$. Тогда имеем диаграмму:
  #let benddeg = 16deg
  #align(center, diagram({
    node((-1, -1), [$ZZ$])
    node((-1, 3), [$ZZ$])
    node((2, 1), [$F({x,y})$])
    node((5, 1), [$G$])
    edge((-1, 3), (2, 1), [$i_1$], label-side: left, "->")
    edge((-1, -1), (2, 1), [$i_2$], label-side: right, "->")
    edge((-1, 3), (5, 1), [$j_1$], label-side: right, "->", bend: -benddeg)
    edge((-1, -1), (5, 1), [$j_2$], label-side: left, "->", bend: benddeg)
  }))

  Определим отображение множеств $f: {x,y} -> G$ следующим образом:
  $ f(x) = j_1 (1) quad f(y) = j_2 (1) $

  Тогда по универсальному свойству свободной группы существует единственный гомоморфизм $phi: F({x,y}) -> G$ такой, что $f = phi compose j$:
  #align(center, diagram({
    node((-1, -1), [$ZZ$])
    node((-1, 3), [$ZZ$])
    node((2, 1), [$F({x,y})$])
    node((5, 1), [$G$])
    node((-1, 1), [${x,y}$])
    edge((-1, 3), (2, 1), [$i_1$], label-side: left, label-pos: 0.3, "->")
    edge((-1, -1), (2, 1), [$i_2$], label-side: right, label-pos: 0.3, "->")
    edge((-1, 3), (5, 1), [$j_1$], label-side: right, "->", bend: -benddeg)
    edge((-1, -1), (5, 1), [$j_2$], label-side: left, "->", bend: benddeg)
    edge((-1, 1), (2, 1), [$j$], label-side: left, "->")
    edge((-1, 1), (5, 1), [$f$], label-side: right, "->", bend: -benddeg)
    edge((2, 1), (5, 1), [$phi$], label-side: left, "-->")
  }))

  Проверим коммутативность треугольников:
  $ (phi compose i_1)(1) = phi(x) = j_1 (1) $
  $ (phi compose i_2)(1) = phi(y) = j_2 (1) $

  Тогда $F({x,y})$ --- копроизведение $ZZ product.co ZZ$ в $Grp$ и $F({x,y}) tilde.equiv ZZ ast.op ZZ$.

  == Обобщение на ${x_1, ..., x_n}$

  Для ${x_1, ..., x_n}$ поступим аналогично:
  + Определим канонические вложения $i_k (1) := x_k$
  + Предположим, что есть $G$ и набор морфизмов ${j_k: ZZ -> G}_(k=1)^n$.
  + Определим отображение множеств $f(x_k) := j_k (1)$.

  По тем же соображениям это даёт нам изоморфизм $F({x_1, ..., x_n}) tilde.equiv product.co_(i=1)^n ZZ$.

  Для абелевых групп ничего не меняется. Только группа $G$ должна быть абелева.

  == Категорное решение

  Функтор свободной группы $F: Set -> Grp$ сопряжён слева забывающему функтору, а значит сохраняет копределы:
  $ F( product.co_(i=1)^n {*} ) tilde.equiv product.co_(i=1)^n F({*}) tilde.equiv product.co_(i=1)^n ZZ $
]
