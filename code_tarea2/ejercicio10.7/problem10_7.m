A = [2 1 2 2 2;
     1 2 1 2 2;
     2 1 2 1 2;
     2 2 1 2 1;
     2 2 2 1 2];

% Primer valor propio y su vector propio (metodo de la potencia)
[l1, u1, k1] = PowerD(A);

% Segundo valor propio (método de deflacion, iteraciones ortogonales a u1)
[l2, k2] = PowerDef(A, u1);

% Valores propios exactos, ordenados por modulo de mayor a menor
lambda = eig(A);
[~, idx] = sort(abs(lambda), 'descend');
lambda = lambda(idx);

% Tabla de resultados
fprintf('%-10s %-20s %-12s %-12s\n', 'Valor', 'Metodo', 'Iteraciones', 'Aproximacion');
fprintf('%-10s %-20s %-12d %-12.4f\n', 'lambda_1', 'PowerD', k1, l1);
fprintf('%-10s %-20s %-12d %-12.4f\n', 'lambda_2', 'PowerDef', k2, l2);

fprintf('\nValores propios exactos: %s\n', mat2str(round(lambda', 4)));