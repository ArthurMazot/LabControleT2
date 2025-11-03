clear all
close all

dados = load('ensaio.txt');
hold on

plot(dados(:,1), 'r')
plot(dados(:,2), 'g')
plot(dados(:,3), 'b')
legend('Bloco 1', 'Bloco 2', 'Diferença');

Yt = dados(:,3);
Ut(1:500, 1) = 1;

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
step(K*Cs*tf1/(1+K*Cs*tf1))

%Discretiza o compensador com um tempo de amostragem = 1
%e utilizando o metodo 'zoh'
Cn = c2d(Cs, 1, 'zoh');