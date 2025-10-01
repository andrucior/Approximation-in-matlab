function [] = test4()
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

f = @(x) x - x .^ 3 / 6 + x .^ 5 / factorial(5) - x .^ 7 / ...
    factorial(7) + x .^ 9 /factorial(9) - x .^ 11 / factorial(11) + ...
    x .^ 13 / factorial(13) - x .^ 15 / factorial(15); 
disp("Aproksymacja dla szeregu Taylora funkcji sin(x)");
disp("f = (@(x) x - x .^ 3 / (3!) + ...  - x .^ 15/(15!)");
disp("Spodziewany wynik: współczynnik przy sin(x) bliski 1");
disp("Obliczone współczynniki: ")
m = 10;
n = 10 ^ 3;
g = P1Z60_AKU_trigapr(f, m, n);
T = table((1:10)', [g(2:m + 1)]', g(m + 2:2 * m + 1)', ...
    'VariableNames', ["i" "coefficient_cos(i*x)" "coefficient_sin(i*x)"]);
disp(T);
disp("Wyraz wolny: ");
disp(g(1));

end % function
