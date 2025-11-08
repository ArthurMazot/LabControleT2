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
%Kp e ki foram pensados para colocar um zero em -0.01382 que é um polo da planta
Kp = 1;
Ki = 0.01382;
Cs = Kp*(s+Ki/Kp)/s; %Compensador

figure(2)
rlocus(Cs*tf1)

figure(3)
hold on
K = 0.1; %Ganho do Sistema
step(tf1/28.2) %Malha aberta / pelo ganho Dc
step(feedback(K*Cs*tf1, 1, -1)) %Malha fechada
legend('Malha aberta', 'Malha fechada');

Cn = c2d(Cs, 1, 'zoh');
%Discretiza o controlador com um tempo de amostragem = 1
%e utilizando o metodo 'zoh'
%       z - 0.9862
% Cn =  ----------
%         z - 1
%Equação de recorrencia
%Y[n+1] - Y[n] = X[n+1] - 0.9862*X[n]
%Y[n] - Y[n-1] = X[n] - 0.9862*X[n-1]
%Y[n] = Y[n-1] - 0.9862*X[n-1] + X[n]