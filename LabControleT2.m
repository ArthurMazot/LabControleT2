clear all
close all

dados = load('ensaio.txt');
hold on

plot(dados(:,1), 'r')
plot(dados(:,2), 'g')
plot(dados(:,3), 'b')
legend('Bloco 1', 'Bloco 2', 'Diferença');

Yt = dados(:,3); %Saida do Sistema
Ut(1:500, 1) = 1; %Entrada do sistema (Degrau)

%Estimativa da planta do sistema encontrado com a ferrameno ident usando Ut de input e Yt de saida
%          0.3898
% tf1 =  -----------
%        s + 0.01382
%com um fit de 95%+-
tf1 = load('tf.mat');
tf1 = tf1.tf1;

s = tf('s');
Kp = 100;
Ki = 1000;
Cs = Kp*(s+Ki/Kp)/s; %Compensador

figure(2)
rlocus(Cs*tf1)

figure(3)
K = 8; %Ganho do Sistema / Ganho pra não ter sobressinal baseado no rlocus do sistema
step(K*Cs*tf1/(1+K*Cs*tf1)) %Aplicando um degrau no sistema pra ver como ele reage

%Discretiza o controlador com um tempo de amostragem = 1
%e utilizando o metodo 'zoh'
%            z^2 - 0.9863 z + 3.292e-05
%Cn = -----------------------------------------
%     z^3 - 0.9863 z^2 + 3.179e-05 z + 7.49e-24
Cn = c2d(K*Cs*tf1/(1+K*Cs*tf1), 1, 'zoh');
%Equação de recorrencia (Terminar)
%Y[n]*z^3 - 0.9863*Y[n]*z^2 + 3.179e-5*Y[n]*z + 7.49e-24*Y[n] = 
%X[n]*z^2 - 0.9863*X[n]*z + 3.292e-5*X[n]