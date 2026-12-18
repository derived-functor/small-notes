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

#let Re = math.op("Re")
#let Im = math.op("Im")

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

#task(1, "Разминка")[
  Докажите основные оценки, связывающие модуль с действительной и мнимой частями, а также *неравенство треугольника*: для любых $z, w in CC$
  $ |Re z| <= |z|, quad |Im z| <= |z|, quad |z| <= |Re z| + |Im z|, $
]

#solution("1")[
  Пусть $z = a + b i$.
  $abs(a) <=^? sqrt(a^2 + b^2)$. Возведём в квадрат и получаем: $ a^2 <= a^2 + b^2 ==> |a| <= sqrt(a^2 + b^2) $

  Аналогично:
  $ b^2 <= a^2 + b^2 ==> |b| <= sqrt(a^2 + b^2) $
  $ a^2 + b^2 <= a^2 + 2 abs(a b) + b^2 ==> sqrt(a^2 + b^2) <= abs(a) + abs(b) $
]

#task(2, "Разминка")[
  Опираясь только на определение сходимости и неравенство треугольника, докажите, что:
  #enum(
    [сходящаяся комплексная последовательность имеет единственный предел;],
    [всякая сходящаяся комплексная последовательность ограничена;],
    [$z_n -> z$ в $CC$ тогда и только тогда, когда $|z_n - z| -> 0$ в $RR$.],
  )
]

#solution("2")[
  Будем обозначать $abs(z - z')$ с помощью метрики $d(z, z')$.
  + Пусть у последовательность $z_n$ два разных предела --- $z, w in CC$.

    Пусть $epsilon > 0$.
    Положим $N_1 in NN, N_1 >= 1$ такое, что $ d(z_n, z) < epsilon/2, quad forall n >= N_1. $

    Аналогично положим $N_2 in NN, N_2 >= 1$ такое, что $ d(z_n, w) < epsilon/2, quad forall n >= N_2. $

    Выберем $N = max(N_1, N_2)$.
    Тогда по неравенству треугольника:
    $ d(z, w) <= d(z, z_n) + d(z_n, w) < epsilon, quad forall n >= N $

    Тогда для любого положительного $epsilon$ расстояние от $z$ до $w$ всегда меньше $epsilon$. Тогда $z = w$.
  + Пусть $z_n -> z$, $epsilon > 0$ и $N$ такое, что $ d(z_n, z) < epsilon quad forall n >= N $

    По неравенству треугольника:
    $ d(z_N, 0) <= d(z_N, z) + d(z, 0) <= epsilon + abs(z) $
    Положим $M = epsilon + abs(z)$.

    Часть индексов $n < N$ конечна, а значит ограничена. Положим $M' > 0$ такое, что $ abs(z_n) <= M' quad forall n < N. $

    Положим $L := M + M'$. Тогда
    - $n < N$: $abs(z_n) <= M' < L$
    - $n >= N$: $abs(z_n) <= M <= L$.

    То есть $abs(z_n) <= L$ для любых $n$.

  + ($==>$) Пусть $z_n -> z$. Тогда для любого $epsilon > 0$ существует $N >= 1$ такое, что:
    $ abs(z_n - z) <= epsilon quad forall n >= N $
    Тогда $abs(z_n - z)$ стремится к 0 в $RR$.

    ($arrow.l.double.long)$ Пусть $abs(z_n - z) -> 0$. Тогда для любого $epsilon > 0$ существует $N >= 1$ такое, что:
    $ abs(z_n - z) <= epsilon quad forall n >= N $
    Что даёт $z_n -> z$ в $CC$.
]


#task(3, "Материалы, п. 3")[
  Докажите, что сходимость комплексной последовательности ${z_n}$ эквивалентна сходимости последовательностей её действительной и мнимой частей ${Re z_n}$ и ${Im z_n}$ в $RR$, причём в случае сходимости
  $ lim_(n -> oo) z_n = lim_(n -> oo) Re z_n + i lim_(n -> oo) Im z_n. $
]

#solution("3")[
  ($==>$) Пусть $z_n -> z$. Обозначим $z_n = a_n + b_n i, z = a + b$.
  Тогда для любого $epsilon > 0$ существует $N >= 1$ такое, что
  $ abs(z_n - z) <= epsilon quad forall n >= N $
  Но $ abs(z_n - z) = sqrt( (a_n - a)^2 + (b_n - b)^2 ) $

  Тогда
  $ epsilon >= abs(z_n - z) >= abs(a_n - a) ==> abs(a_n - a) <= epsilon ==> a_n -> a $
  Аналогично $ b_n -> b $

  ($arrow.l.double.long$) Пусть $a_n -> a, b_n -> b$.
  Пусть $epsilon > 0$ и $N >= 1$ такое, что $forall n >= N$
  $ abs(a_n - a) < epsilon/2 quad quad abs(b_n - b) <= epsilon/2 $

  Тогда
  $ abs(z_n - z) <= abs(a_n - a) + abs(b_n - b) <= epsilon $

  Тогда $abs(z_n - z) -> 0$ и $z_n -> z$.

  В силу линейности пределов:
  $ lim_(n -> infinity) z_n = lim_(n -> infinity) (a_n + i b_n) = lim_(n -> infinity) a_n + i lim_(n -> infinity) b_n = a + i b = z $
]

#task(4, "Материалы, п. 4", hard: true)[
  Докажите теорему Больцано–Вейерштрасса для комплексных последовательностей в замкнутых прямоугольнике и круге:
  #enum(
    [всякая последовательность точек замкнутого прямоугольника $P subset CC$ содержит сходящуюся подпоследовательность, предел которой принадлежит $P$;],
    [всякая последовательность точек замкнутого круга $overline(D)(z_0, R) subset CC$ содержит сходящуюся подпоследовательность, предел которой принадлежит $overline(D)(z_0, R)$.],
  )
]

#solution("4", hard: true)[
  + Обозначим $z_n = a_n + i b_n$, $z_n in P forall n$. Тогда $a_n in [alpha, beta], b_n in [gamma, delta]$.
    По теореме Больцано Вейерштрасса существуют сходящиеся подпоследовательности $a_n_k$ и $b_n_k$. Тогда положим
    $ z := lim_(k -> infinity) a_n_k + lim_(l -> infinity) b_n_k $
  + Пусть $z_n in overline(D)_R (z_0) forall n$.

    Пусть $P = [a_0 - R, a_0 + R] times [b_0 - R, b_0 + R]$.
    Покажем, что замкнутый шар лежит в этом прямоугольнике.
    Пусть $w in overline(D)_R (z_0), w = a + b i$:
    $ abs(a - a_0) <= abs(w - z_0) <= R ==> a_0 - R <= a <= a_0 + R $
    $ abs(b - b_0) <= abs(w - z_0) <= R ==> b_0 - R <= b <= b_0 + R $
    Тогда $w in P$ и $overline(D)_R (z_0) subset P$.
    
    В таком случае существует сходящаяся подпоследовательность $z_n_k -> z in P$.
    Проверим, что $z in overline(D)_R (z_0)$.

    Пусть $epsilon > 0$ и $N >= 1$ такое, что $d(z_n_k, z) < epsilon$. Тогда
    $ d(z, z_0) <= underbrace(d(z, z_n_k), < epsilon) + underbrace(d(z_n_k, z_0), <= R) $
    Получаем $ d(z, z_0) <= R + epsilon $

    Предположим, что $d(z, z_0) > R$. Тогда $d(z, z_0) - R > 0$. Положим $epsilon := (d(z, z_0) - R)/2$. Тогда
    $ d(z, z_0) <= (d(z, z_0) - R)/2 $
    Получили противоречие. Тогда $d(z, z_0) <= R$.
]

#task(5, "Материалы, п. 5", hard: true)[
  Докажите *критерий Коши* для комплексных последовательностей: последовательность ${z_n}$ в $CC$ сходится тогда и только тогда, когда она фундаментальна.
]

#solution(5, hard: true)[
  ($==>$) Пусть $z_n -> z$, $epsilon > 0$ и $N >= 1$ такое, что $d(z_n, z) <= epsilon/2$.
  $ d(z_n, z_m) <= d(z_n, z) + d(z, z_m) ==> d(z_n, z_m) <= epsilon quad forall n,m >= N $

  ($arrow.l.double.long$) Пусть $z_n = a_n + i b_n$, $epsilon > 0$ и $N >= 1$ такое, что $d(z_n, z_m) <= epsilon$. Тогда
  $ epsilon >= d(z_n, z_m) >= d(a_n, a_m) ==> d(a_n, a_m) <= epsilon $
  Аналогично для $b_n, b_m$. Тогда ${a_n}, {b_n}$ --- фундаментальные последовательности и имеют предел.
  Тогда положим $z := lim_(n -> infinity) (a_n + i b_n)$. Тогда $z_n -> z$.
]
