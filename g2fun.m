function gapr = g2fun(g, x)
% Projekt 1, zadanie 60
% Andrzej Kupiec, 327370

gapr = zeros(1, length(x));
m = length(g)- 1;
m = m/2;
for i = 1:2*m + 1
    if i == 1
        gapr = g(1) * ones(1, length(x));
    elseif m>1 && i < m + 2
        gapr = gapr + g(i) * cos((i-1) * x);
    else 
        gapr = gapr + g(i) * sin((i-m-1) * x);
    end
end