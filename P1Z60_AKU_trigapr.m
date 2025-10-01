function g = P1Z60_AKU_trigapr(f, m, n)
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370
%
% Aproksymacja trygonometryczna ciągła na przedziale [0, 2pi] 
% z wykorzystaniem złożonej kwadratury trapezów
% Wejście:
%   f - uchwyt do funkcji aproksymowanej L^2_w (0, 2pi)
%   m - największy współczynnik przy x, funkcja będzie aproksymowana  m-tą 
%       sumą szeregu Fouriera, zatem łącznie będzie sumą 2m + 1 elementów
%   n - liczba podprzedziałów kwadratury trapezów używana do obliczania
%       iloczynu skalarnego
% 
% Wartość iloczynu m * n nie powinna przekroczyć 10^8
%
% Wyjście:
%   g - poziomy wektor współczynników z bazy, w postaci:
%       [   g(1)        g(2)    ...   g(m + 1)    g(m + 2) ... g(2m + 2) ]
%        wyraz wolny     współczynniki przy cos         wsp. przy sin

coefs = 1:m;
x = linspace(0, 2 * pi, n + 1);

% Obliczamy wyraz wolny ze wzoru
g(1) = kwadTrapMat(f(x), 0, 2 * pi) / ( 2 * pi);

% Tworzymy macierz f1, w której wierszach będą wartości cos(i * x) * f(x) 
% oraz f2, z wartościami sin(i * x) * f(x), gdzie i = 1, 2, ..., m, 
f1 = cos(coefs' * x) .* f(x);
f2 = sin(coefs' * x) .* f(x);

% Obliczamy współczynniki korzystając z funkcji pomocniczej
cos_c = kwadTrapMat(f1, 0, 2 * pi) / pi;
sin_c = kwadTrapMat(f2, 0, 2 * pi) / pi;

% Wyniki łączymy w jeden wektor poziomy
g = [g cos_c' sin_c'];

end % function

