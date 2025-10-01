clear
disp("Calculate coefficients for @(x)sin(x)+cos(5*x)+10*sin(6*x)+19");
f = @(x) sin(x)+cos(5*x)+10*sin(6*x)+19;
m = 10;
n = 10^7;
disp("Calculating P1Z60_AKU_trigapr(f, 10, 10^7)...");
g = P1Z60_AKU_trigapr(f, m, n);
T=table([g(1), zeros(1,9)]', g(2:m+1)', g(m+2:2*m+1)','VariableNames',...
    ["Constant term" "cosine coefs" "sine coefs"], 'RowNames', ...
    ["1" "2" "3" "4" "5" "6" "7" "8" "9" "10"]);
disp(T);
