function [] = test3()
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

disp("Liczenie błędu średniokwadratowego aproksymacji");
disp("Wynik oczekiwany: przy zwiększaniu m funkcja aproksymująca będzie");
disp("dążyć do funkcji aproksymowanej");
disp("Funkcja aproksymowana: f = @(x) cos(x .^ 2)");
disp("n = 10 ^ 4, m = [3 5 7]");
f = @(x) cos(x.^2);
m = [3 5 7];
n = 10 ^ 4;
x = linspace(0, 2 * pi, n);
%close all
figure
hold on
for i=1:length(m)
    g = P1Z60_AKU_trigapr(f, m(i), n);
    if i==1
        fapr = @(x) g(1) + g(2) * cos(x) + g(3) * cos(2 * x) + g(4) ...
        * cos(3 * x) + g(5) * sin(x) + g(6) * sin(2 * x) + g(7) ...
        * sin(3 * x); 
        disp("Błąd dla m = 3");
    elseif i==2
        fapr = @(x) g(1) + g(2) * cos(x) + g(3) * cos(2 * x) + g(4) * ...
        cos(3 * x) + g(5) * cos(4 * x) + g(6) * cos(5 * x) + g(7) * ...
        sin(x) + g(8) * sin(2 * x) + g(9) * sin(3 * x) + g(10) * ...
        sin(4 * x) + g(11) * sin(5 * x); 
        disp("Błąd dla m = 5");
        title("Aproksymacja dla m = 3");
    else
        fapr = @(x) g(1) + g(2) * cos(x) + g(3) * cos(2 * x) + g(4) * ...
        cos(3 * x) + g(5) * cos(4 * x) + g(6) * cos(5 * x) + g(7) * ...
        cos(6 * x) + g(8) * cos(7 * x) + g(9) * sin(x) + g(10) * ...
        sin(2 * x) + g(11) * sin(3 * x) + g(12) * sin(4 * x) + g(13) * ...
        sin(5 * x) + g(14) * sin(6 * x) + g(15) * sin(7 * x); 
        disp("Błąd dla m = 7");
        title("Aproksymacja dla m = 5");
    end
    subplot(3,1,i);
    plot(x, f(x), "-r", x, fapr(x), "-b");
    axis([0 2*pi -2 2]);
    legend("Funkcja dokładna", "Funkcja aproksymująca");
    err = kwadTrapMat((f(x) - fapr(x)) .^ 2, 0, 2 * pi);
    disp(err);
end
title("Aproksymacja dla m = 7");

end % function