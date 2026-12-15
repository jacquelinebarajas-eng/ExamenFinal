function A = Laplacian1dD(n)
% Matriz del laplaciano 1D con condiciones de Dirichlet.
% Entrada:
%   n: tamano de la matriz.

    h = 1/(n+1);
    e = ones(n,1);
    A = (2*diag(e) - diag(e(1:n-1),1) - diag(e(1:n-1),-1)) / h^2;
end