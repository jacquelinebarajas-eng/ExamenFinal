function [l, u, k] = PowerD(A)
% Metodo de la potencia (Algoritmo 10.1).
% Entradas: 
%     l: aproximacion del valor propio de mayor modulo de A.
%     u: aproximacion del vector propio correspondiente.
%     k: numero de iteraciones realizadas.

    n = size(A, 1);
    tol = 1e-6;
    maxit = 1000;

    u = ones(n, 1) / sqrt(n);       % vector unitario con entradas iguales
    for k = 1:maxit
        y = A * u;
        u = y / norm(y);            % normalizacion
        l = u' * A * u;             % cociente de Rayleigh
        if norm(A*u - l*u) < tol    % criterio de paro
            break
        end
    end
end