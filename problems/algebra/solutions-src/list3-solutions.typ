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

#let GL = math.op("GL")
#let SL = math.op("SL")
#let SO = math.op("SO")
#let SU = math.op("SU")
#let tors = math.op("tors")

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

#task(1, "Dummit & Foote, §2.1, упр. 1, 2")[
  Выясните, является ли указанное подмножество подгруппой соответствующей группы:
  #enum(
    [множество комплексных чисел вида $a + a i$ ($a in RR$) в аддитивной группе $(CC, +)$;],
    [единичная окружность $S^1 = {z in CC mid(|) |z| = 1}$ в мультипликативной группе $(CC^times, dot.op)$;],
    [множество транспозиций (двухэлементных циклов) в симметрической группе $S_n$ при $n >= 3$;],
    [множество нечётных целых чисел вместе с нулём в аддитивной группе $(ZZ, +)$;],
    [множество ${x in RR without {0} mid(|) x^2 in QQ}$ в мультипликативной группе $(RR^times, dot.op)$.],
  )
]

#solution(1)[
  В каждой из задач будем обозначать подмножество как $H$.
  + Определим диагональ $Delta: RR -> CC, a mapsto (a,a)$. Тогда $H = Delta(RR)$.
    Пусть $(a,a), (b,b) in H$.
    $ (a,a) - (b, b) = (a-b, a-b) = Delta(a-b) in H $
    Тогда $H$ --- подгруппа.
  + $H = S^1$. Любое $z in H$ записывается в виде $z = e^(i phi), phi in [0, 2pi]$.
    Пусть $e^(i phi), e^(i psi) in H$. Тогда
    $ e^(i phi) dot e^(-i psi) = e^(i(phi - psi)) in H $
    Тогда $H = S^1$ подгруппа в $CC^times$
  + Пусть $(12), (23) in H$. Их произведение (если рассматривать перестановки как операторы):
    $ (12)(23) = (123) in.not H $
    $H$ не замкнута относительно операции, тогда это не подгруппа $S_n$.
  + Знаем, что $1 in H$, но $1 + 1 = 2 in.not H$. Тогда $H$ не подгруппа $ZZ^+$
  + Пусть $a, b in H$ и $a = p/q, b = n/m$.
    $ a dot 1/b = a/b $
    Проверим, что $(a/b)^2 in QQ$:
    $ a^2 / b^2 = (p^2 / q^2)/(m^2 / n^2) = (p^2 dot m^2)/(q^2 dot n^2) $
    Так как $QQ^times$ --- группа, то это произведение лежит в $QQ$ и тогда $H$ --- подгруппа.
]

#task(2, "Dummit & Foote, §2.1, упр. 4, 5")[
  #enum(
    [Приведите явный пример группы $G$ и её бесконечного подмножества $H subset.eq G$, которое замкнуто относительно групповой операции, но *не* является подгруппой в $G$.],
    [Пусть $G$ — конечная группа порядка $n = |G| > 2$. Докажите, что в $G$ не может существовать подгруппы порядка $n - 1$.],
  )
]

#solution(2)[
  + Положим $G = ZZ$, а $H = NN$. В $NN$ нет нейтрального элемента по сложению и обратных, хотя оно замкнуто относительно сложения.
  + Пусть $H$ --- подгруппа $G$ и $abs(H) = n-1$. Так как $n > 2$, то в $H$ есть как минимум один нетривиальный элемент, назовём его $h$.
    $ G \\ H = {g} $
    Рассмотрим произведение $g h$. Оно обязано лежать в $H$, т.к. $h != e$, но тогда и $h^(-1) g^(-1)$ лежит в $H$, откуда $g^(-1)$ и $g$ в $H$ --- противоречие.
    Тогда не существует подгруппы $H$ порядка $n-1$.
]

#task(3, "Dummit & Foote, §2.1, упр. 8, 10, 15; Aluffi, II.6.6")[
  #enum(
    [Докажите, что пересечение $inter.big_(i in I) H_i$ произвольного непустого семейства подгрупп группы $G$ является подгруппой в $G$.],
    [Пусть $H$ и $K$ — подгруппы группы $G$. Докажите, что их объединение $H union K$ является подгруппой в $G$ тогда и только тогда, когда $H subset.eq K$ или $K subset.eq H$.],
    [Пусть $H_1 subset.eq H_2 subset.eq H_3 subset.eq dots.c$ — возрастающая цепочка подгрупп группы $G$. Докажите, что их объединение $union.big_(i=1)^infinity H_i$ также является подгруппой в $G$.],
  )
]

#solution(3)[
  + Пусть $a,b in inter.big_i H_i$. Тогда очевидно, что $a b^(-1) in inter.big_i H_i$, т.к. $a, b in H_i forall i$, а $H_i$ подгруппа, т.е. содержит $b^(-1)$ и замкнута относительно операции.
    Тогда $inter.big_i H_i$ --- подгруппа.
  + ($==>$) Пусть $H union K$ --- подгруппа $G$ и пусть $H subset.eq.not K$. \
    Пусть $x in H union K$, тогда $x^(-1) in H union K$. Импликация верна, если $x in K$ и $x^(-1) in H$, но $K$ подгруппа. В таком случае, $K subset.eq H$.

    ($<==$) Если $H subset.eq K$, то $H union K = K$ --- подгруппа. \
    Если $K subset.eq H$, то $H union K = H$ --- подгруппа.
  + Пусть $a, b in union.big_(i=1)^infinity$. Тогда существуют индексы $i, j$ и, не умаляя общности, $i < j$ такие, что $a in H_i, b in H_j$.
    Но тогда $a, b in H_j$. Так как это подгруппа, то $a b^(-1) in H_j$, а тогда $a b^(-1) in union.big_(i=1)^n H_i$. В таком случае, $union.big_(i=1)^infinity$ --- подгруппа
]

#task(5, "Aluffi, II.6.3", hard: true)[
  Докажите, что любая матрица из группы $SU_2 (CC)$ может быть единственным образом записана в виде
  $ mat(a + b i, c + d i; -c + d i, a - b i), quad text("где ") a, b, c, d in RR text(" и ") a^2 + b^2 + c^2 + d^2 = 1. $
  _Замечание:_ тем самым группа $SU_2 (CC)$ как топологическое пространство гомеоморфна трёхмерной сфере $S^3 subset RR^4$ (и, в частности, односвязна).
]

#solution(5, hard: true)[
  Обозначив $z = a + b i, w = c + d i$, указанная матрица принимает вид:
  $
  mat(
    z, w; -overline(w), overline(z)
  )
  $

  Пусть
  $ U = mat(
    alpha, beta; gamma, delta
  ) in SU_2 (CC) $

  Тогда имеем равенство $U^* = U^(-1)$. Явно:
  $
  mat(
    overline(alpha), overline(gamma); overline(beta), overline(delta)
  ) =
  mat(
    delta, - beta; - gamma, alpha
  )
  $
  Отсюда $gamma = - overline(beta), delta = overline(alpha)$. Подставим:
  $ U = mat(
    alpha, beta; -overline(beta), overline(alpha)
  ) $
  Получили необходимый вид.
]

#task(6, "Dummit & Foote, §2.1, упр. 6, 12; Aluffi, II.6.5")[
  #enum(
    [Пусть $G$ — абелева группа. Докажите, что множество элементов конечного порядка $G_tors = {g in G mid(|) |g| < infinity}$ является подгруппой в $G$ (_подгруппой кручения_).],
    [Приведите явный пример неабелевой группы $G$, для которой подмножество элементов конечного порядка *не* является подгруппой.],
    [Пусть $G$ — абелева группа, а $n in ZZ$ фиксировано. Докажите, что $G^n = {g^n mid(|) g in G}$ и $G[n] = {g in G mid(|) g^n = 1}$ являются подгруппами в $G$. Верно ли это без предположения коммутативности?],
  )
]

#solution(6)[
  + Пусть $g, h in G_tors$, $abs(g) = n, abs(h) = m$. Так как $G$ абелева, то $(g h)^k = g^k h^k$, а значит $g h$ имеет конечный порядок.
    Тогда $g h^(-1) in G_tors$ и $G_tors$ --- подгруппа.
  + Положим $G = GL_2 (RR)$. В данной группе есть элементы:
  $ g = mat(0, -1; 1, 0), quad h = mat(0, 1; -1, -1), $
  порядки которых 4 и 3 соответственно, однако порядок их произведения бесконечен, из-за чего $GL_2(RR)_tors$ не подгруппа в $GL_2(RR)$.
  + 
    - $G^n$. Пусть $g^n, h^n in G^n$. В силу абелевости $g^n h^n = (g h)^n$. Тогда $(g^n h^(-n)) = (g h^(-1))^n in G^n$, т.к. $g h^(-1) in G$. Тогда $G^n$ --- подгруппа.
      Если же $G$ неабелева, то равенство $(g^n h^(-n)) = (g h^(-1))^n$ в общем случае невыполняется.
    - $G[n]$. Пусть $g, h in G[n]$.
      $ (g h^(-1))^n = g^n h^(-n) = e ==> g h^(-1) in G[n] $
      Если $G$ не абелева, то данное равенство не верно в общем случае.
]

#task(7, "Dummit & Foote, §2.1, упр. 13", hard: true)[
  Пусть $H$ — некоторая подгруппа аддитивной группы рациональных чисел $(QQ, +)$, обладающая свойством: для любого ненулевого элемента $x in H$ выполнено $1/x in H$. \
  Докажите, что либо $H = {0}$, либо $H = QQ$.
]

#solution(7, hard: true)[
  Пусть $H != {0}$. Пусть $x in H$ и $x = p/q != 0$. Так как $H$ --- аддитивная подгруппа, то в циклической подгруппе элемента $x$ лежит $p in ZZ$.
  Тогда $1/p in H$, а в его циклической подгруппе лежит $1 in ZZ$.
  В таком случае $ZZ subset H$ и $1/n in H forall n in ZZ \\ {0}$.

  Пусть $n/m in QQ$. Перепишем в аддитивном виде:
  $ n/m = n (1/m) = underbrace(1/m + dots + 1/m, n) in H $

  Тогда $H = QQ$.
]

#task(8, "Aluffi, II.6.8, II.6.9", hard: true)[
  #enum(
    [Докажите, что абелева группа $A$ является конечно порождённой тогда и только тогда, когда существует сюръективный гомоморфизм $ZZ^(plus.o k) ->> A$ для некоторого натурального $k$.],
    [Докажите, что любая конечно порождённая подгруппа аддитивной группы рациональных чисел $(QQ, +)$ является циклической (то есть имеет вид $d ZZ$ для некоторого $d in QQ$).],
    [Выведите отсюда, что группа $(QQ, +)$ не является конечно порождённой.],
  )
]

#solution(8, hard: true)[
  + ($==>$) Пусть $A = chevron.l a_1, dots, a_n chevron.r$. Тогда любой элемент $x in A$ представляется в виде: $ x = sum_(i=1)^n k_i a_i $

    Положим $k = n$ и обозначим $e_i$ --- стандартные порождающие $ZZ^(plus.o n)$ с единицей на $i$-й позиции.
    Определим $phi: ZZ^(plus.o n) ->> A$ как $(k_1, dots, k_n) mapsto sum_(i=1)^n k_i a_i$. Заметим, что $phi(e_i) = a_i$. Провереим гомоморфность:
    $ phi((k_1, dots, k_n) + (m_1, dots, m_n)) = sum_(i=1)^n k_i a_i + m_i a_i = sum_(i=1)^n k_i a_i + sum_(i=1)^n m_i a_i = phi((k_1, dots, k_n)) + phi((m_1, dots, m_n)) $

    Тогда
    $ x = sum_(i=1)^n k_i a_i = sum_(i=1)^n k_i phi(e_i) = phi(sum_(i=1)^n k_i e_i) $

    ($<==$) Пусть есть $phi: ZZ^(plus.o) ->> A$ --- гомоморфизм. Тогда любой элемент $x in A$ имеет прообраз $y in ZZ^(plus.o k)$:
    $ phi(y) = x $
    $ phi(sum_(i=1)^k k_i e_i) = sum_(i=1)^k k_i phi(e_i) $
    Тогда $A = chevron.l phi(e_1), dots, phi(e_k) chevron.r$
  + Пусть $A = chevron.l p_1/q_1, dots, p_n/q_n chevron.r$ --- подгруппа $QQ^+$. Тогда любой $x in A$ выражается в виде
    $ x = sum_i k_i p_i/q_i $

    Заметим, что $ sum_i (k_i p_i)/q_i = underbrace((1)/(product_i q_i), in QQ) underbrace(sum_i k_i p_i dot product_(j != i) q_i, in ZZ) $
    Тогда, положив $d = 1/(product_i q_i)$, получаем $A = d ZZ$.
  + Пусть $QQ^+$ конечно порождена и $QQ = d ZZ, d in QQ$. Запишем явно:
    $ d ZZ = {dots, -d, 0, d, 2d, dots} $

    Очевидно, что для любого $q in QQ$ $q/2 in QQ$, но $d/2$ в таком предположении не лежит в $QQ$, что даёт противоречие.
    Тогда $QQ^+$ не является конечно порождённой.
]

