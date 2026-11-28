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

#let LIM = math.limits(math.op("LIM"))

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

#task(1, "Т. Тао, упр. 5.1.1", hard: false)[
  Докажите, что всякая последовательность Коши $(a_n)_(n=1)^oo$ ограничена.
  (#emph[Подсказка:] воспользуйтесь тем, что последовательность $a_n$ начиная с некоторого номера является $1$-устойчивой, и поэтому её можно разбить на конечную последовательность и $1$-устойчивую последовательность. К конечной части примените лемму 5.1.14 об ограниченности конечных последовательностей. Заметьте, что число $1$ здесь не играет особой роли — вместо него подошло бы любое другое положительное число.)
]

#solution(1, hard: false)[
  $(a_n)$ eventually $epsilon$-stable
  Можем разделить последовательность на конечную часть и $epsilon$-stable часть, т.к. существует такое $N_epsilon >=1$, что $d(a_j, a_k) <= epsilon forall j,k >= N_epsilon$. Тогда $(a_n)_(n=1)^(N_epsilon-1)$ --- конечная часть, а $(a_n)_(n=N_epsilon)^infinity$ --- $epsilon$-stable часть.

  Для конечной части существует ограничивающее её число $M in QQ$.

  Положим $k_0 := N_epsilon$ и оценим $|a_i|$:
  $ |a_i| <= underbrace(|a_i - a_(N_epsilon)|, <= epsilon) + |a_N_epsilon| $

  Положим $M' := epsilon + |a_N_epsilon|$ и выберем $L := M + M' = M + epsilon + |a_N_epsilon|$. Тогда для $i <= N_epsilon -1$
  $ |a_i| <= M < M + epsilon |a_N_epsilon| $
  А для $i >= N_epsilon$:
  $ |a_i| <= epsilon + |a_N_epsilon| <= M + epsilon + |a_N_epsilon| $

  Рассмотрим случай, когда конечной части нет, т.е. $N_epsilon = 1$. В таком случае достаточно взять $L := epsilon + |a_1|$:
  $ |a_1 - a_k| <= epsilon <= epsilon + |a_1| quad forall k >= 1 $
]

#task(2, "Т. Тао, упр. 5.2.1", hard: false)[
  Покажите, что если $(a_n)_(n=1)^oo$ и $(b_n)_(n=1)^oo$ — эквивалентные последовательности рациональных чисел, то $(a_n)_(n=1)^oo$ является последовательностью Коши тогда и только тогда, когда $(b_n)_(n=1)^oo$ является последовательностью Коши.
]

#solution(2, hard: false)[
  $(=>)$ Пусть $alpha > 0$. Положим $delta = epsilon = alpha/3$. Тогда существует $N >= 1$ такое, что $d(a_n, b_n) <= epsilon$.
  Тогда
  $ d(b_j, b_k) <= d(b_j, a_j) + d(a_j, b_k) <= epsilon + d(a_j, b_k) <= 3 epsilon = alpha $
  (В случае $delta eq.not epsilon$ стоит взять $K = max(N_epsilon, M_delta)$)

  $(arrow.l.double)$. Последовательности эквивалентны тогда и только тогда, когда для любого $epsilon > 0$ существует $N >= 1$ такое, что
  $ d(b_n, a_n) <= epsilon quad forall n >= N $
  Но по свойству метрики $d(b_n, a_n) = d(a_n, b_n)$, поэтому задача сводится к предыдущей.
]

#task(3, "Т. Тао, упр. 5.3.1", hard: false)[
  Пусть $x = LIM_(n -> oo) a_n$, $y = LIM_(n -> oo) b_n$ и $z = LIM_(n -> oo) c_n$ — вещественные числа. Докажите, что при введённом определении равенства вещественных чисел выполнены следующие утверждения: $x = x$; если $x = y$, то $y = x$; наконец, если $x = y$ и $y = z$, то $x = z$.
]

#solution(3, hard: false)[
  + $x = x$ --- очевидно, ведь $(a_n) tilde (a_n)$.
  + $x = y => y = x$. Также очевидно, ведь $(a_n) tilde (b_n) <=> (b_n) tilde (a_n)$.
  + $x = y, y = z => x = z$.
  $(a_n)$ $epsilon$-близко к $(b_n)$, $(b_n)$ $delta$-близко к $(c_n)$. Тогда $(a_n)$ $(epsilon + delta)$-близко к $(c_n)$.
]

#task(4, "Т. Тао, упр. 5.3.2", hard: false)[
  Пусть $x = LIM_(n -> oo) a_n$, $y = LIM_(n -> oo) b_n$ и $x' = LIM_(n -> oo) a'_n$ — вещественные числа. Докажите, что $x y$ также является вещественным числом. Более того, если $x = x'$, то $x y = x' y$.
]

#solution(4, hard: false)[
  Пусть $alpha > 0$. Так как $(a_n)$ и $(b_n)$ --- последовательности Коши, то существуют $M_a, M_b in QQ$, ограничивающие их. Выберем максимальный $M := max(M_a, M_b)$, который будет ограничивать обе последовательности.
  Положим $delta = epsilon = min(1, alpha/(2M + 1))$. Существует $N >= 1$ такое, что $d(a_j, a_k) <= epsilon$ и $d(b_j, b_k) <= delta$ для любых $j, k >= N$.

  Согласно предложению 4.3.7(h) (Т. Тао, #emph[Analysis I]),
  для любых рациональных чисел $u, v, z, w$ и $epsilon, delta > 0$ из 
  $|u - v| <= epsilon$ и $|z - w| <= delta$ следует оценка
$ |u z - v w| <= epsilon |z| + delta |u| + epsilon delta. $

  Таким образом, имеем оценку
  $ d(a_j b_j, a_k b_k) <= 2M epsilon + epsilon^2 $
  Так как $epsilon <= 1$, то $epsilon^2 <= epsilon$. Тогда
  $ d(a_j b_j, a_k b_k) <= epsilon (2M + 1) <= alpha. $

  Тогда $(a_n b_n)$ --- последовательность Коши.
]
