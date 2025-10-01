function g = P1Z60_AKU_trigapr_first(f, m, n)
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370
%
% Aproksymacja trygonometryczna ciągła na przedziale [0, 2pi] 
% z wykorzystaniem złożonej kwadratury trapezów
% Wejście:
%   f - uchwyt do funkcji aproksymowanej
%   m - największy współczynnik przy x, funkcja będzie aproksymowana  m-tą 
%       sumą szeregu Fouriera (więc łącznie będzie sumą 2m+1 elementów)
%   n - liczba podprzedziałów kwadratury trapezów używana do obliczania
%       iloczynu skalarnego
%
% Wyjście:
%   g    - uchwyt do funkcji aproksymującej

a0 = 1/(2*pi) * kwadTrap(f, 0, 2*pi, n);
fun = num2str(a0);
fstring = func2str(f);
g = fun;

for i = 1:m
    cos_string = ['cos(x*' num2str(i) ')'];
    sin_string = ['sin(x*' num2str(i) ')'];
    fstring1 = [ fstring '.*' cos_string];
    fstring2 = [ fstring '.*' sin_string];
    f1 = str2func(fstring1);
    f2 = str2func(fstring2);
    a = kwadTrap(f1, 0, 2*pi, n)/pi;
    b = kwadTrap(f2, 0, 2*pi, n)/pi;
    g = [ g '+' num2str(a) '*' cos_string  '+' num2str(b) '*' sin_string ];
end
g = ['@(x) ' g];
g = str2func(g);


