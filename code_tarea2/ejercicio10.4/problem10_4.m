% Problema 10.4 de la página 221
% Función PowerD aplicando el metodo de la potencia con matrices
% simetricas. Se comparan los resultados con los valores propios exactos 
% calculados con eig.

A = [2 2 1 0; 2 0 0 0; 1 0 0 2; 0 0 2 -2];
B = [15 0 9 0; 0 24 0 0; 9 0 15 0; 0 0 0 16];
C = [1 2 -3 4; 2 1 4 -3; -3 4 1 2; 4 -3 2 1];

matrices = {A, B, C};
nombres  = {'A', 'B', 'C'};

fprintf('%-7s %-12s %-9s %-34s %-34s\n', 'Matriz', 'Iteraciones', 'l', 'u', 'Valores propios exactos');
for i = 1:3
    [l, u, k] = PowerD(matrices{i});
    lambda = sort(eig(matrices{i}))';
    fprintf('%-7s %-12d %-9.4f %-34s %-34s\n', nombres{i}, k, l, ...
            mat2str(round(u', 4)), mat2str(round(lambda, 4)));
end