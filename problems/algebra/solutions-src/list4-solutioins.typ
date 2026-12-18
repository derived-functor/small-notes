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

#let Inn = math.op("Inn")
#let PSL = math.op("PSL")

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

#task(1, [Aluffi 7.1])[
  Перечислите все подгруппы группы $S_3$ и определите, какие из них нормальны, а какие — нет.
]

#solution("1")[
  Каждая из транспозиций образует подгруппу, изоморфную $ZZ slash 2$, получаем: $ {e, (12)}, {e, (13)}, {e, (23)}. $
  Ни одна из них не нормальна.

  Можно заметить, что если в подмножестве есть хотя бы 2 транспозиции или транспозиция и цикл, то подгруппа окажется равна всей $S_3$.
  Поэтому подгрупп всего 5: 3 описаны выше, $A_3 = {e, (123), (132)}$ и ${e}$.

  Нормальные из всех подгрупп только $A_3$ и ${e}$.
]

#task(2, [Aluffi 7.2])[
  Обязательно ли *образ* гомоморфизма групп является *нормальной* подгруппой в принимающей группе?
]

#solution("2")[
  Нет, например образ вложения $i: ZZ slash 2 arrow.hook S_3$ не обладает нормальностью.
]

#task(3, [Aluffi 7.7])[
  Пусть $G$ — группа, $n$ — положительное целое число, и пусть $H subset.eq G$ — подгруппа, порождённая всеми элементами порядка $n$ в группе $G$. Докажите, что $H$ нормальна в $G$.
]

#solution("3")[
  Пусть $gamma_g in Inn(G)$, $h_1, h_2, dots, h_k$ --- все элементы порядка $n$ в $G$, то есть порождающие $H$.
  Тогда любой $x in H$ представляется в виде $x = h_(i_1)^epsilon_1 dots h_(i_k)^epsilon_k$.

  Заметим, что для любого элемента $h$ порядка $n$ его образ $gamma_g (h)$ также является элементом порядка $n$:
  $ gamma_g (h)^n = g h^n g^(-1) = e $

  Тогда
  $ gamma_g (x) = gamma_g (h_(i_1)^epsilon_1) dots gamma_g (g_(i_k)^epsilon_k) in H $
  и $H$ нормальна.
]

#task(4, [Aluffi 7.10])[
  Пусть $G$ — группа и $H subset.eq G$ — её подгруппа. Покажите, что $H$ нормальна в $G$ тогда и только тогда, когда для любого $gamma in Inn(G)$ выполняется $gamma(H) subset.eq H$. Выведите отсюда, что если $H$ нормальна в $G$, то существует естественный гомоморфизм $Inn(G) -> Aut(H)$.
]

#solution("4")[
  ($==>$) Пусть $H$ нормальна. Тогда для любого $h in H$ его образ $gamma (h)$ лежит в $H$, т.к. существует $g in G$ такое, что $gamma(h) = g h g^(-1) in H$.

  ($arrow.l.double.long$) Пусть $gamma (H) subset.eq H, forall gamma in Inn(G)$, $h in H$. Тогда его образ лежит в $H$ и существует такое $g in G$, что
  $ gamma(h) = g h g^(-1) in H $
  Так как это верно для любого $h in H$ и для любого $gamma in Inn(G)$, то $H$ нормальна.
]

#task(5, [Aluffi 7.6])[
  Пусть $G$ — группа, а $n$ — положительное целое число. Рассмотрим отношение
  $ a tilde.op b <==> (exists g in G) quad a b^(-1) = g^n. $
  #list(
    [Покажите, что в общем случае $tilde.op$ *не* является отношением эквивалентности.],
    [Докажите, что $tilde.op$ является отношением эквивалентности, если $G$ коммутативна, и найдите соответствующую подгруппу группы $G$.],
  )
]

#solution("5")[
  - Действительно, пусть $a tilde b, b tilde c$. Тогда существуют $g_1, g_2 in G$ такие, что $g_1^n = a b^(-1), g_2^n = b c^(-1)$.
    Их произведение равно $g_1^n g_2^n = a c^(-1)$, но оно не представляется в виде $g_3^n$ в неабелевом случае. Тогда это не отношение эквивалентности.
    
  - Проверим, что это отношение эквивалентности:
    1. $a tilde a$. Верно: $a a^(-1) = e$. Возьмём в качестве $g$ самое $e$.
    2. $a tilde b$. Тогда $a b^(-1) = g^n$. Умножим $a b^(-1) b a^(-1) = e$. Тогда $b a^(-1) = g^(-n)$ и $b tilde a$.
    3. Так как $G$ абелева, то за $g_3$ возьмём $g_1 g_2$. Тогда $(g_1 g_2)^n = a c^(-1)$.

    Соответствующей подгруппой является $G^n = {g^n | g in G}$.
]

#task(6, [Aluffi 7.5], hard: true)[
  Определим отношение эквивалентности $tilde.op$ на $SL_2 (ZZ)$, положив $A tilde.op A' <==> A' = plus.minus A$. Докажите, что $tilde.op$ согласовано с групповой структурой. Факторгруппа $SL_2 (ZZ)\/tilde.op$ обозначается через $PSL_2 (ZZ)$ и называется *модулярной группой*. Докажите, что группа $PSL_2 (ZZ)$ порождается (смежными классами) матриц
  $ mat(delim: "(", 0, -1; 1, 0) quad "и" quad mat(delim: "(", 1, -1; 1, 0). $
  (Если воспользоваться результатом упражнения 6.10, доказательство будет совсем несложным.) Отметим, что первый элемент имеет в $PSL_2 (ZZ)$ порядок $2$, второй — порядок $3$, а их произведение имеет бесконечный порядок.
]

#solution("6", hard: true)[
  Проверим, что данное отношение эквивалентности согласованно с групповой структурой. Пусть $A tilde A', B in SL_2 (ZZ)$.
  Проверим, что $B A tilde B A'$:
  - Если $A' = A$: $B A' = B A$
  - Если $A' = (-1) A$: $B A' = B (-1) A = (-1) B A$
  Тогда $B A' tilde B A$. Аналогично проверяется, что $A' B tilde A B$. Тогда отношение эквивалентности согласованной с групповой структурой
  и существует естественная проекция $pi: SL_2 (ZZ) ->> PSL_2 (ZZ)$.

  По упражнению 6.10 имеем матрицы
  $ s = mat(
    0, -1; 1, 0
  ), quad t = mat(
    1, 1; 0, 1
  ) $
  И $ SL_2 (ZZ) = chevron.l s, t chevron.r $
  Обозначим указанную в задаче матрицу:
  $ r = mat(1, -1; 1, 0) $
  
  Тогда любая матрица в $SL_2 (ZZ)$ представляется в виде произведения этих двух матриц и их обратных.
  Тогда в фактор группе, в силу гомоморфности $pi$, они также будут порождающими.

  Заметим, что
  $ r s = mat(-1, -1; 0, -1) tilde t $
  Тогда в $pi(r s) = pi(t)$ и $ PSL_2 (ZZ) = chevron.l pi(s), pi(r) chevron.r $
]

#task(7, [Aluffi 7.11])[
  Пусть $G$ — группа, а $[G,G]$ — подгруппа в $G$, порождённая всеми элементами вида $a b a^(-1) b^(-1)$ (*коммутант* группы $G$). Докажите, что $[G,G]$ нормальна в $G$. (*Подсказка:* в обозначениях сопряжения $g dot.op a b a^(-1) b^(-1) dot.op g^(-1) = gamma_g (a b a^(-1) b^(-1))$.) Докажите, что факторгруппа $G\/[G,G]$ коммутативна.
]

#solution("7")[
  Пусть $a b a^(-1) b^(-1) in [G, G]$.
  $ gamma_g (a b a^(-1) b^(-1)) = gamma_g (a) gamma_g (b) gamma_g (a)^(-1) gamma_g (b)^(-1) in [G, G] $
  Тогда $[G,G]$ нормальна.
]

#task(8, [Aluffi 7.12], hard: true)[
  Пусть $F = F(A)$ — свободная группа, а $f : A -> G$ — отображение множеств из $A$ в *коммутативную* группу $G$. Докажите, что $f$ индуцирует единственный гомоморфизм $F\/[F,F] -> G$, где $[F,F]$ — коммутант группы $F$ из предыдущей задачи. Выведите отсюда, что $F\/[F,F] tilde.equiv F^"ab" (A)$.
]

#solution("8", hard: true)[
  По универсальному свойству свободной группы существует единственный гомоморфизм $phi: F -> G$.
  Заметим, что $phi(x y) = phi(y x)$. Тогда $[F, F] subset.eq ker phi$ и по универсальному свойству фактора существует единственный гомоморфизм $tilde(phi): F slash [F, F] -> G$.

  В таком случае $F slash [F, F]$ удовлетворяет универсальному свойству свободной абелевой группы и $Fab(A) tilde.equiv F slash [F, F]$.
]

#task(9, [Aluffi 7.13], hard: true)[
  Пусть $A, B$ — множества, а $F(A)$ и $F(B)$ — соответствующие свободные группы. Предположим, что $F(A) tilde.equiv F(B)$. Докажите, что если множество $A$ конечно, то множество $B$ также конечно и $A tilde.equiv B$ (множества равномощны). (Воспользуйтесь предыдущей задачей, чтобы усилить соответствующий результат для свободных абелевых групп.)
]

#solution("9", hard: true)[
  Очевидно, что $phi([F(A), F(A)]) = [F(B), F(B)]$. Тогда зададим
  $ overline(phi): F(A) slash [F(A), F(A)] -> F(B) slash [F(B), F(B)], quad a [F(A), F(A)] mapsto phi(a) [F(B), F(B)] $
  Проверим корректность. Пусть $a, a' in F(A)$, $a tilde a'$, тогда существует $x in [F(A), F(A)]$ такой, что $a' = a x$. Тогда
  $ phi(a') = phi(a) underbrace(phi(x), in [F(B), F(B)]) ==> phi(a) tilde phi(a') $
  Тогда $overline(phi)$ --- изоморфизм и $Fab (A) tilde.equiv Fab (B)$.

  Для свободных абелевых групп верно, что если они изоморфны и $A$ конечно, то $A tilde.equiv B$, а значит и $B$ конечно.
]
