function []  = numtest(m,n)
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

tic
close all
figure
f = @(x) sign(sin(x));
g = P1Z60_AKU_trigapr(f,m,n);
x = linspace(0,2*pi, n);
h = g2fun(g, x);
plot(x, f(x),'-r', x, h, 'b');
err = (f(x) - h).^2;
axis([0 2*pi -2 2]);
legend("Funkcja aproksymowana", "Funkcja aproksymująca");
nodes_ind = [randi(length(x), [1, 10])];
nodes_ind = [nodes_ind length(x)];
T = table(x(nodes_ind)' , f(x(nodes_ind))', h(nodes_ind)', err(nodes_ind)', ...
    'VariableNames', ["x" "f(x)" "f*(x)" "błąd"]);
disp(T);
toc
end