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