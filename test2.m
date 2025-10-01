function [] = test2()
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

disp("Test poprawności obliczania współczynników - część 2");
disp("Funkcja aproksymowana: 2 * cos(x) .^ 3 - 2 * sin(x) .^ 2 .* cos(x)");
disp("Spodziewany wynik: 1 przy cos(3 * x) i 1 przy cos(x)");
disp("n = 10 ^ 6, m = 5");
disp("Błąd dla zadanych parametrów powinien być mniejszy niż 2.1e-04");
f = @(x) 2 * (cos(x)) .^3 - 2 * (sin(x)) .^2 .* cos(x);
n = 10^6;
m = 5;
g = P1Z60_AKU_trigapr(f,m,n);
T = table((1 : 5)', [g(2 : m + 1)]', g(m + 2:2 * m + 1)', ...
    'VariableNames', ["i" "coefficient_cos(i*x)" "coefficient_sin(i*x)"]);
disp(T);
disp("Obliczony wyraz wolny: ");
disp(g(1));

end % function