# Examen final: Modelación Numérica en Ingeniería I

**Autora:** Jacqueline Barajas Gamas

Este repositorio contiene los códigos en MATLAB y el reporte del examen final. 

## Contenido del repositorio

```
ExamenFinal/
├── ExamenFinal_ModNum_BarajasGamasJacqueline.pdf   Reporte completo del examen
├── code_tarea1/                                    Métodos iterativos para sistemas lineales
│   ├── problem4.m
│   └── problem7.m
├── code_tarea2/                                    Métodos para valores y vectores propios
│   ├── ejercicio10.4/
│   │   ├── PowerD.m
│   │   └── problem10_4.m
│   ├── ejercicio10.7/
│   │   ├── PowerD.m
│   │   ├── PowerDef.m
│   │   └── problem10_7.m
│   └── ejercicio10.8/
│       ├── Laplacian1dD.m
│       ├── PowerI.m
│       └── problem10_8.m
└── report/
    ├── ExamenFinal_ModNum_BarajasGamasJacqueline.pdf
    └── reference/                                  Bibliografía consultada
```

## Descripción de los ejercicios

### Métodos iterativos para sistemas lineales (`code_tarea1`)

| Archivo | Ejercicio | Descripción |
|---|---|---|
| `problem4.m` | Ejercicio 4, p. 180 (Quarteroni et al.) | Análisis de convergencia de tres métodos iterativos para una matriz pentadiagonal $A = M + N + D$, mediante el radio espectral de sus matrices de iteración. |
| `problem7.m` | Ejercicio 7, p. 181 (Quarteroni et al.) | Convergencia de los métodos de Jacobi y Gauss–Seidel, y parámetro óptimo del método de Richardson con $P = I$ y $P = D$. |

### Métodos para valores y vectores propios (`code_tarea2`)

| Carpeta | Ejercicio | Descripción |
|---|---|---|
| `ejercicio10.4/` | Ejercicio 10.6, p. 221 (Allaire y Kaber) | Función `PowerD`: método de la potencia para aproximar el valor propio de mayor módulo y su vector propio. Se prueba con tres matrices simétricas. |
| `ejercicio10.7/` | Ejercicio 10.7, p. 221 (Allaire y Kaber) | Función `PowerDef`: método de la potencia con deflación para obtener los dos valores propios de mayor módulo. |
| `ejercicio10.8/` | Ejercicio 10.8, p. 221 (Allaire y Kaber) | Función `PowerI`: método de la potencia inversa para aproximar el valor propio de menor módulo, probada con la matriz del laplaciano 1D (`Laplacian1dD`). |

### Funciones principales

| Función | Entradas | Salidas |
|---|---|---|
| `[l, u, k] = PowerD(A)` | Matriz `A` | `l`: valor propio de mayor módulo; `u`: vector propio; `k`: iteraciones |
| `[l, k] = PowerDef(A, u)` | Matriz `A`, vector `u` | `l`: valor propio de mayor módulo en el complemento ortogonal de `u`; `k`: iteraciones |
| `[l, u, k] = PowerI(A)` | Matriz `A` | `l`: valor propio de menor módulo; `u`: vector propio; `k`: iteraciones |
| `A = Laplacian1dD(n)` | Tamaño `n` | Matriz `A = (1/h^2) tridiag(-1, 2, -1)`, con `h = 1/(n+1)` |

Todas las funciones del método de la potencia inician con el vector unitario de entradas iguales y se detienen cuando el residuo es menor que `1e-6` o tras 1000 iteraciones.

## Reporte técnico: PageRank

El reporte incluye una sección dedicada al algoritmo PageRank, basada en el artículo:

> M. Franceschet, *PageRank: Standing on the Shoulders of Giants*, Communications of the ACM, 54(6):92–101, 2011.

En ella se explica el modelo del navegante aleatorio, su formulación como cadena de Markov, la existencia y unicidad del vector PageRank mediante el teorema de Perron–Frobenius, y su cálculo con el método de la potencia, ilustrado con el ejemplo de 11 páginas del artículo.

## Requisitos

- MATLAB (cualquier versión reciente). No se requieren toolboxes adicionales.

## Ejecución

Cada carpeta es independiente. Para ejecutar un ejercicio, se abre MATLAB en la carpeta correspondiente y corre su script principal. Por ejemplo:

```matlab
cd code_tarea2/ejercicio10.7
problem10_7
```

Los scripts imprimen los resultados en forma de tabla en la ventana de comandos.

## Referencias

- G. Allaire y S. M. Kaber, *Numerical Linear Algebra*, Springer, 2008.
- A. Quarteroni, R. Sacco y F. Saleri, *Numerical Mathematics*, Springer.
- M. Franceschet, *PageRank: Standing on the Shoulders of Giants*, Communications of the ACM, 54(6):92–101, 2011. Disponible en [arXiv:1002.2858](https://arxiv.org/abs/1002.2858).
