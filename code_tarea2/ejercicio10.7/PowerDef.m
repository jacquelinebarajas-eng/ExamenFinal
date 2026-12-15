function [l, k] = PowerDef(A, u)
% Metodo de la potencia con deflacion: el vector de iteracion se mantiene 
% ortogonal al vector dado u.
% Entradas: 
%   l: aproximacion del valor propio de mayor modulo de A restringido al 
%      complemento ortogonal de u.
%   k: numero de iteraciones realizadas.

    n = size(A, 1);
    tol = 1e-6;
    maxit = 1000;

    u = u / norm(u);                % u unitario
    x = ones(n, 1) / sqrt(n);       % vector unitario con entradas iguales
    x = x - (u' * x) * u;           % proyeccion ortogonal a u
    x = x / norm(x);

    for k = 1:maxit
        y = A * x;
        y = y - (u' * y) * u;       % se elimina la componente en u
        x = y / norm(y);            % normalizacion
        l = x' * A * x;             % cociente de Rayleigh
        if norm(A*x - l*x) < tol    % criterio de paro
            break
        end
    end
end