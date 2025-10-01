function [I] = kwadTrapMat(Y, a, b)
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370
%
% Funkcja liczy przybliżoną wartość całki jednej albo wielu funkcji 
% za pomocą złożonej kwadratury trapezów - wersja macierzowa
% Wejście:
% Y   - macierz wartości funkcji w n + 1 równoodległych punktach między 
%       a i b. Wartości jednej funkcji powinny znajdować się w jednym 
%       wierszu, zatem macierz jest postaci [ f1(a) f1(a+h) ... f1(b);
%                                             f2(a) f2(a+h) ... f2(b);
%                                             ...   ...     ... ...     
%                                             fi(a) fi(a+h) ... fi(b); ]
% a,b - krańce przedziału całkowania
%
% Wyjście:
% I   - obliczony wektor pionowy przybliżeń całki, pierwszy wiersz 
%       odpowiada całce funkcji f1, drugi f2, etc.

% Obliczamy liczbę podprzedziałów n oraz ich długość H
n = size(Y, 2) - 1;
H = (b - a) / n;

% Ze wzoru sumujemy dwukrotnie elementy od indeksu 2 do przedostatniego 
% w wierszu 
I = 2 * sum(Y(:, 2:end - 1), 2);

% Dodajemy wartości na krańcach  przedziałów i mnożymy przez H / 2
I = I + Y(:, 1) + Y(:, end);
I = I * H / 2;

end % function