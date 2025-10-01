

a0 = 1/2*pi * kwadTrap(f, 0, 2*pi, n);
g = @(x) a0;

for i = 2:2:m
    base_cos = @(x) cos(x*(i-1));
    base_sin = @(x) sin(x*(i-1));
    a = 1/pi * kwadTrap(@(x) f(x) .* base_cos(x), 0, 2*pi, n);
    b = 1/pi * kwadTrap(@(x) f(x) .* base_sin(x), 0, 2*pi, n);
    g = @(x) g + a * base_cos(x) + b * base_sin(x);
end

