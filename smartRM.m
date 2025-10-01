function [Q,err,K,Lrow] = smartRM(f,a,b,tol,m0,Kmin,Kmax)
% Autor: Andrzej Kupiec
% SMARTRM funkcja przybliżająca wartość całki funkcji
% Za argumenty wejściowe przyjmuje: f - wskaźnik na funkcję, 
% a,b -przedział całkowania, m0+1 - liczba węzłów złożonej kwadratury
% trapezów T(0,0), Kmin, Kmax - minimalna i maksymalna liczba etapów
% ekstrapolacji, tol - dokładność całki, dla której program kończy
% działanie
% Argumenty wyjściowe: Q - obliczone przybliżenie całki, err - przybliżony
% błąd wyniku Q, K - liczba wykonanych etapów ekstrapolacji, Lrow - wektor
% przybliżeń całki z ostatniego wiersza Tablicy Romberga
% Funkcja oblicza metodą Romberga przybliżenie całki, jednak w pierwszym
% kroku wyznacza złożoną kwadraturę trapezów zamiast prostej


T=zeros(Kmax+1,Kmax+1);
T(1,1) = kwadTrap(f,a,b,m0);
K=0;
N=m0;
for i=2:Kmax+1
    k2= 4;
    T(i,1) = 0.5 * (T(i-1,1)+kwad_prost(f,a,b,N));  
    for j=2:i 
        T(i,j) = (k2 * T(i,j-1) - T(i-1,j-1)) / (k2 - 1);
        k2 = 4 * k2;
    end
    N= N*2;
    K = K+1;
    err = (abs(T(K+1,K+1)-T(K,K))) / max(1, abs(T(K+1,K+1)));
    if (K>= Kmin) && (err <= tol)
        break;
    end
   

end
%Lrow = zeros(1,i);
Lrow = T(i,1:i);
Q = T(i,i);


end %function