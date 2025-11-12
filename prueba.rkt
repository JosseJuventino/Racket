#lang racket 

; Ejercicio 1: Suma de elementos de una lista
(define numeros '(1 2 3 4 5)) ; Definimos una lista de números

(define suma (foldl + 0 numeros)) ; Sumamos los elementos de la lista usando foldl

(displayln suma)

; Ejercicio 2: Filtrar mayores a un numero
(define umbral 3) ; Definimos el umbral
(define mayores-a-umbral (filter (lambda (x) (> x umbral)) numeros)) ; Filtramos los números mayores al umbral
(displayln mayores-a-umbral)

; Ejercicio 3: Producto de una lista
(define producto (foldl * 1 numeros)) ; Calculamos el producto de los elementos de la lista usando foldl
(displayln producto)

; Ejercicio 4: Mapear una función sobre una lista
(define dup (map (lambda (x) (* x 2)) numeros)) ; Elevamos al cuadrado cada elemento de la lista
(displayln dup)

; Ejercicio 5: Cuadrado de una lista
(define cuadrado (map (lambda (x) (* x x)) numeros))
(displayln cuadrado)

; Ejercicio 7: Seleccionar numeros pares
(define pares(filter (lambda (x) (= (modulo x 2) 0)) numeros ))
(displayln pares)

; Esas funciones de arriba yo la hice usando modulo, pero racket ya trae sus funciones built in
; even? — verifica si es par
; odd? — verifica si es impar
; zero? — verifica si es 0
; positive? — verifica si es positivo
; negative? — verifica si es negativo
; sqr — eleva al cuadrado (para tu ejercicio 5)
; expt — potencia general: (expt 2 3) → 8

; Ejercicio 8: calcular promedio
(define promedio (/ (foldl + 0 numeros) (length numeros)))
(displayln promedio)

; Ejercicio 9: Elevar los elementos a una potencia n
(define (potencia n) (map (lambda (x) (expt x n)) numeros))
(displayln (potencia 2))

; Ejercicio 10: Contar elementos que superan valor
(define (valsup n) (filter (lambda (x) (> x n)) numeros))
(displayln (length (valsup 2)))

; Ejercicio 11: Aplicar una funcion 2 veces
(define (funtwo f x)
    (f (f x))
)
(displayln (funtwo sqrt 16))

; Ejercicio 12: Producto de los elementos mayores a 5, es decir 480
(define (pmayfivem l)
  (foldl * 1 (map (lambda (x) x) (filter (lambda (x) (> x 5)) l)))
)

(displayln (pmayfivem '(2 5 6 8 3 10)))

; esta version es menos redundante porque map payaso esta de más
(define (pmayfive l)
  (foldl * 1 (filter (lambda (x) (> x 5)) l)))
(displayln (pmayfive '(2 5 6 8 3 10)))

; filter lannza una lista, esa lista ya esta filtrada con los mayores a 5
; luego el map solo la re devuelve aunque es redundante y por ultimo a todo eso, se le hace un foldl para multiplicarlo

