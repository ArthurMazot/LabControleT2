%clear all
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
Ki = 2000;
Cs = Kp*(s+Ki/Kp)/s; %Compensador

figure(2)
rlocus(Cs*tf1)

figure(3)
K = 8; %Ganho do Sistema / Ganho pra não ter sobressinal baseado no rlocus do sistema
step(feedback(K*Cs*tf1, 1, -1)) %Aplicando um degrau no sistema pra ver como ele reage

%Discretiza o controlador com um tempo de amostragem = 1
%e utilizando o metodo 'zoh'
%       100 z + 1900
% Cn =  ------------
%          z - 1
Cn = c2d(Cs, 1, 'zoh');
%Equação de recorrencia (Terminar)
%Y[n+1] - Y[n] = 100*X[n+1] + 1900*X[n]
%Y[n] = Y[n+1] - 100*X[n+1] + 1900*X[n]