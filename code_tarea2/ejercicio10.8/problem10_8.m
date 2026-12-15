valores_n = [5 10 20 50 100];

fprintf('%-6s %-12s %-12s %-12s\n', 'n', 'Iteraciones', 'l', 'Exacto');
for n = valores_n
    A = Laplacian1dD(n);
    [l, u, k] = PowerI(A);
    h = 1/(n+1);
    exacto = 4/h^2 * sin(pi*h/2)^2;   % menor valor propio exacto
    fprintf('%-6d %-12d %-12.4f %-12.4f\n', n, k, l, exacto);
end