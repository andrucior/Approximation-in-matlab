n=3000; 
x=randi(15,1,n); %500 random characters
y = qammod(x,16); %signal generation for QAM16 modulation 
y_noise= awgn(y,10,'measured'); %add white Gaussian Noise SNR 10 dB 
z = qamdemod(y_noise,16); %signaldemodulation
%data visualizations
sy=scatterplot(y,1,0,'b*'); 
hold on; 
scatterplot(y_noise,1,0,'g.',sy); 
legend('Signal Constellation','ReceivedSignal'); 
hold off; 
%error 
error = z-x; %non zero is error 
error_percentage= nnz(error)/n