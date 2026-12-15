% Ejercicio 7 de la página 181

A = [62 24  1  8 15;
     23 50  7 14 16;
      4  6 58 20 22;
     10 12 19 66  3;
     11 18 25  2 54];
b = 110*ones(5,1);
D = diag(diag(A));
L = tril(A,-1);
U = triu(A,1);

% Radios espectrales de las matrices de iteración de Jacobi y Gauss-Seidel
BJ  = -D \ (L + U);
BGS = -(D + L) \ U;
rho_J  = max(abs(eig(BJ)))   % rho_J = 0.9280
rho_GS = max(abs(eig(BGS)))   % rho_GS = 0.3066


%  P = I
lambda = eig(A);
lmin = min(lambda);  lmax = max(lambda);
alpha_opt_I = 2/(lmin + lmax)  % alpha_opt_I = 0.0150
rho_opt_I   = (lmax - lmin)/(lmax + lmin)  % rho_opt_I = 0.6452

% P = D
lambda = eig(D \ A);
lmin = min(lambda);  lmax = max(lambda);
alpha_opt_D = 2/(lmin + lmax)  % alpha_opt_D = 0.8510
rho_opt_D   = (lmax - lmin)/(lmax + lmin)  % rho_opt_D = 0.6407