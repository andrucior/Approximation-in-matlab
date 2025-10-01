function [] = test1()
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

disp("Test poprawności obliczania współczynników");
disp("Współczynniki obliczamy dla f = @(x) sin(5 * x) + cos(2 * x) + 19");
disp("Błąd kwadratury trapezów:");
disp("E(f) = -1/12 * H ^ 2 * (b - a) * f''(c), gdzie a < c < b");
disp("Zatem na przedziale [0, 2*pi] dla n = 10 ^ 7 powinien wynosić");
disp("mniej 6.2e-05. Przyjmujemy wartość m równą 5");

f = @(x) sin(5 * x) + cos(2 * x) + 19;
m = 5;
n = 10^7;
g = P1Z60_AKU_trigapr(f, m, n);
T = table((1 : 5)', [g(2 : m + 1)]', g(m + 2 : 2 * m + 1)', ...
    'VariableNames', ["i" "coefficient_cos(i*x)" "coefficient_sin(i*x)"]);
disp(T);
disp("Obliczony wyraz wolny: ");
disp(g(1));

end % function