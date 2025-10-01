function y = myDiric(x)
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here


for i = 1:length(x)
    if x(i) == 0 || x(i) == 1 || x(i) == 2 || x(i) == 3 || x(i) == 4 || ...
            x(i) == 5 || x(i) == 6
        y(i) = 1;
    else
        y(i) = 0;
    end
end