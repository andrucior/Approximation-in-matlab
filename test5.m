function [] = test5()
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

disp("Test funkcji KwadTrapMat");
disp("Kwadtratura trapezów jest drugiego rzędu, zatem wynik będzie" ...
    +" dokładny dla funkcji stałych i liniowych");
disp("f1 = @(x) 1, f2 = @(x) x");
disp("Całka liczona jest na przedziale [0,1]");
disp("Oczekiwane wartości: 1 i 0.5");
Y = [1 1 1; 0 0.5 1];
I = kwadTrapMat(Y, 0, 1);
disp("Wynik całki z f1:");
disp(I(1));
disp("Wynik całki z f2: ");
disp(I(2));
disp("Błąd jest dany wzorem:");
disp("E(f) = -1/12 * H^2 * (b - a) * f''(c), gdzie a < c < b");
disp("Zatem dla funkcji f2 = @(x) x.^2, na przedziale [0,3]" + ...
    ", przy n = 1, wynosi dokładnie 4.5");
Y = [0 9];
I = kwadTrapMat(Y, 0, 3); 
disp("Oczekiwany wynik: 13.5 lub 4.5");
disp("Wynik całki z f3:")
disp(I);

end % function