function [l, u, k] = PowerI(A)
% Metodo de la potencia inversa (Algoritmo 10.2).
% Entradas:
%      l: aproximacion del valor propio de menor modulo de A.
%      u: aproximacion del vector propio asociado.
%      k: numero de iteraciones realizadas.

    n = size(A, 1);
    tol = 1e-6;
    maxit = 1000;

    [L, U, P] = lu(A);              % factorizacion LU, se calcula una sola vez
    u = ones(n, 1) / sqrt(n);       % vector unitario con entradas iguales
    for k = 1:maxit
        y = U \ (L \ (P*u));        % se resuelve A*y = u
        u = y / norm(y);            % normalizacion
        l = u' * A * u;             % cociente de Rayleigh
        if norm(A*u - l*u) < tol*abs(l)    % criterio de paro relativo
            break
        end
    end
end