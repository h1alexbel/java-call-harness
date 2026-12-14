// # SPDX-FileCopyrightText: Copyright (c) 2026 Aliaksei Bialiauski
// # SPDX-License-Identifier: MIT
#import "@preview/touying:0.8.1": *
#import themes.simple: *
#import "theme.typ": *

#let title = "Generation of Method Call Harnesses"
#let subtitle = "for Static Analysis of Java Programs"
#let author = "Белявский Алексей Вадимович"
#let separator = "·"
#let institution = "Факультет компьютерных наук, НИУ ВШЭ"
#let year = 2026
#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-colors(
    primary: accent,
    secondary: muted,
  ),
  config-info(
    title: [#title],
    subtitle: [#subtitle],
    author: [#author],
    date: [#year],
    institution: [#institution],
  ),
  header: none,
  footer: self => text(size: 12pt, fill: muted)[#title #separator #year]
)
#show heading.where(level: 1): set text(size: 24pt)
#show: set text(size: 18pt)

// we need to align visuals here
#title-slide[
  = #title

  #subtitle

  #author

  Научный руководитель: Бородин Алексей Евгеньевич

  #institution

  #year
]

#slide[
  = Актуальность
  - Поведение метода может зависеть от состояния объекта, сформированного при его создании.
  - Разные конструкторы одного класса могут создавать объекты с различными состояниями.
  - Изолированный анализ методов не всегда позволяет учитывать взаимосвязь между инициализацией объекта и последующими вызовами методов.
  #v(1em)
  #align(center)[
    *Необходимо учитывать контекст создания объекта при анализе его методов.*
  ]
]

#slide[
  = Цель и задачи
  *Цель* - Разработать механизм автоматической генерации цепочек вызовов методов Java-программ с
  учётом контекста создания объектов для последующего использования в статическом анализе.
  #v(1em)
  *Задачи*
  + Исследовать существующие подходы к представлению вызовов методов и генерации последовательностей.
  + Разработать алгоритм генерации цепочек вызовов на основе конструкторов классов.
  + Реализовать преобразование сгенерированных цепочек в промежуточное представление (IR).
  + Интегрировать механизм в инфраструктуру статического анализатора Svace.
  + Провести экспериментальную оценку на реальных больших Java-проектах.
]

#slide[
  = Требования к решению
  #grid(
    columns: (1fr, 1fr),
    rows: (1fr, 1fr),
    gutter: 1em,
    [
      *Constructor awareness*
      Генерация должна учитывать все доступные конструкторы класса.
    ],
    [
      *Argument preservation*
      Параметры конструкторов должны сохраняться и корректно представляться в сигнатурах harness-методов.
    ],
    [
      *IR compatibility*
      Результат генерации должен быть совместим с промежуточным представлением статического анализатора для последующего анализа сгенерированных методов.
    ],
    [
      *Scalability*
      Генерация должна масштабироваться на большие Java-проекты с большим количеством классов и методов.
    ],
  )
]

#slide[
  = Предлагаемый подход

  - Извлечение конструкторов и нестатических и неприватных методов класса.
  - Генерация отдельного harness для каждого конструктора.
  - Создание объекта с сохранением аргументов конструктора.
  - Формирование условных вызовов методов созданного объекта.
]

#slide[
  #grid(
    columns: (1fr, 0.65fr),
    gutter: 1em,
    [
      *Исходный класс*
      ```java
      class A {
          String value;

          A() {
              value = null;
          }

          A(String s) {
              value = s;
          }

          void foo() {
              value.toString(); // value==null => NPE!
          }
      }
      ```
    ],
    [
      *Сгенерированные harnesses*
      ```java
      void h0(boolean c0) {
          A a = new A();
          if (c0) {
              a.foo(); // NPE!
          }
      }

      void h1(String p0, boolean c0) {
          A a = new A(p0);
          if (c0) {
              a.foo(); // No NPE
          }
      }
      ```
    ],
  )
]

#slide[
  #grid(
    columns: (0.7fr, 1.3fr),
    gutter: 1em,
    align: center,
    [
      Сгенерированный `h0` в IR.
    ],
    [
      #align(center)[
        #image("h0-ir.svg", width: 43%)
      ]
    ],
  )
]
#slide[
  = Существующие подходы
]

#slide[
  = Перспективы
]
