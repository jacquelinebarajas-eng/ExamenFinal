% Ejercicio 4 de la página 180 

n = 10;
M = eye(n) - diag(ones(n-1,1),-1) - diag(ones(n-2,1),-2);
N = M';
D = 8*eye(n);

% inciso a)
Ba = -(M + D) \ N;
rho_a = max(abs(eig(Ba)))  % rho_a = 0.1450

% inciso b)
Bb = -D \ (M + N);
rho_b = max(abs(eig(Bb)))  % rho_b = 0.5000


%  inciso c)
Bc = -(M + N) \ D;
rho_c = max(abs(eig(Bc)))  % rho_c = 12.2870