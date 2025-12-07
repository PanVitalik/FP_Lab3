<p align="center"><b>МОНУ НТУУ КПІ ім. Ігоря Сікорського ФПМ СПіСКС</b></p>
<p align="center">
<b>Звіт з лабораторної роботи 3</b><br/>
"Конструктивний і деструктивний підходи до роботи зі списками"<br/>
дисципліни "Вступ до функціонального програмування"
</p>
<p align="right"><b>Студент</b>: Лисенко Віталій КВ-22</p>
<p align="right"><b>Рік</b>: 2025</p>

## Загальне завдання
Реалізуйте алгоритм сортування чисел у списку двома способами: функціонально і
імперативно.
1. Функціональний варіант реалізації має базуватись на використанні рекурсії і
конструюванні нових списків щоразу, коли необхідно виконати зміну вхідного
списку. Не допускається використання: псевдо-функцій, деструктивних операцій,
циклів . Також реалізована функція не має бути функціоналом (тобто приймати на
вхід функції в якості аргументів).
2. Імперативний варіант реалізації має базуватись на використанні циклів і
деструктивних функцій (псевдофункцій). Не допускається використання функцій
вищого порядку або функцій для роботи зі списками/послідовностями, що
використовуються як функції вищого порядку. Тим не менш, оригінальний список
цей варіант реалізації також не має змінювати, тому перед виконанням
деструктивних змін варто застосувати функцію copy-list (в разі необхідності).
Також реалізована функція не має бути функціоналом (тобто приймати на вхід
функції в якості аргументів).

Алгоритм, який необхідно реалізувати, задається варіантом (п. 3.1.1). Зміст і шаблон
звіту наведені в п. 3.2.
Кожна реалізована функція має бути протестована для різних тестових наборів. Тести
мають бути оформленні у вигляді модульних тестів (наприклад, як наведено у п. 2.3).

## Варіант 3
Алгоритм сортування обміном No2 (із використанням прапорця) за незменшенням.

## Лістинг функції з використанням конструктивного підходу
```lisp
;; Основна функція для сортування бульбашкою у функціональному стилі
(defun bubble-sort-recursive (data)
  (let ((size (length data)))
    (if (< size 2)
        data
        (outer-recursion data (- size 1)))))

;; Зовнішній рекурсивний цикл (контролює кількість проходів)
(defun outer-recursion (data boundary)
  (multiple-value-bind (updated-data swap-occurred)
      (single-pass data boundary)
    (if (or (= swap-occurred 0) (<= boundary 0))
        updated-data
        (outer-recursion updated-data (- boundary 1)))))

;; Один прохід по списку з порівняннями та обмінами
(defun single-pass (data boundary)
  (if (or (<= boundary 0) (null (cdr data)))
      (values data 0)
      
      (let ((first-elem (car data))
            (second-elem (cadr data))
            (remaining (cddr data)))
        
        (if (> first-elem second-elem)
            (multiple-value-bind (processed-tail swap-flag)
                (single-pass (cons first-elem remaining) (- boundary 1))
              (values (cons second-elem processed-tail) 1))
            
            (multiple-value-bind (processed-tail swap-flag)
                (single-pass (cdr data) (- boundary 1))
              (values (cons first-elem processed-tail) swap-flag))))))
```

### Тестові набори та утиліти
```lisp
;;; Тестування функціонального сортування
(defun check-functional-sort (name input expected)
  (format t "~:[FAILED~; passed~]... ~a~%"
          (equal (bubble-sort-recursive input) expected)
          name))

(defun test-functional-sort ()
  (check-functional-sort "Пустий список"
                          nil nil)
  (check-functional-sort "Одиночний елемент"
                          '(5) '(5))
  (check-functional-sort "Впорядкована послідовність"
                          '(1 2 3 4 5) '(1 2 3 4 5))
  (check-functional-sort "Обернена послідовність"
                          '(5 4 3 2 1) '(1 2 3 4 5))
  (check-functional-sort "Довільний набір" 
                          '(6 1 5 3 2 4 0) '(0 1 2 3 4 5 6))
  (check-functional-sort "Повторювані значення"
                          '(4 2 1 3 2 4) '(1 2 2 3 4 4)))

(test-functional-sort)
```

### Тестування
```lisp
 passed... Пустий список
 passed... Одиночний елемент
 passed... Впорядкована послідовність
 passed... Обернена послідовність
 passed... Довільний набір
 passed... Повторювані значення
```

## Лістинг функції з використанням деструктивного підходу
```lisp
;; Сортування бульбашкою в імперативному стилі
(defun bubble-sort-iterative (data)
  (let* ((arr (copy-list data))
         (size (length arr)))
    
    (if (< size 2)
        arr
        (let ((limit (- size 1))
              (swapped 1))
          
          (loop while (= swapped 1)
            do
              (setf swapped 0)
              
              (loop for idx from 0 below limit
                    do
                      (when (> (nth idx arr) (nth (1+ idx) arr))
                        
                        (let ((temp (nth idx arr)))
                          (setf (nth idx arr) (nth (1+ idx) arr))
                          (setf (nth (1+ idx) arr) temp)
                          
                          (setf swapped 1))))
              
              (decf limit))

          arr))))
```

### Тестові набори та утиліти
```lisp
;;; Тестування імперативного сортування
(defun check-imperative-sort (name input expected)
  (format t "~:[FAILED~; passed~]... ~a~%"
          (equal (bubble-sort-iterative input) expected)
          name))

(defun test-imperative-sort ()
  (check-imperative-sort "Пустий список"
                          nil nil)
  (check-imperative-sort "Одиночний елемент"
                          '(5) '(5))
  (check-imperative-sort "Впорядкована послідовність"
                          '(1 2 3 4 5) '(1 2 3 4 5))
  (check-imperative-sort "Обернена послідовність"
                          '(5 4 3 2 1) '(1 2 3 4 5))
  (check-imperative-sort "Довільний набір" 
                          '(6 1 5 3 2 4 0) '(0 1 2 3 4 5 6))
  (check-imperative-sort "Повторювані значення"
                          '(4 2 1 3 2 4) '(1 2 2 3 4 4)))

(format t "~%")
(test-imperative-sort)
```

### Тестування
```lisp
 passed... Пустий список
 passed... Одиночний елемент
 passed... Впорядкована послідовність
 passed... Обернена послідовність
 passed... Довільний набір
 passed... Повторювані значення
```