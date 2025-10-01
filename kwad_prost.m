function [y] = kwad_prost(f,a,b,N)

H = (b-a)/N;
y = sum(f(a+H/2:H:b))*H;

end