function [I] = kwadTrap(f, a, b, n)
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370
%
% Funkcja licząca całkę metodą złożonej kwadratury trapezów - wersja 
% z uchwytem do funkcji
% Wejście:
% f   - uchwyt do funkcji
% a,b - krańce przedziałów
% n   - liczba podprzedziałów
%
% Wyjście:
% I   - przybliżona wartość całki

H = (b - a) / (n - 1);
I = (sum(f((a + H:H:b - H))) * 2 + f(a) + f(b)) * (H / 2);

end % function