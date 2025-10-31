clear all
close all

dados = load('ensaio.txt');
hold on

plot(dados(:,1), 'r')
plot(dados(:,2), 'g')
plot(dados(:,3), 'b')
legend('Bloco 1', 'Bloco 2', 'Diferença');

Yt = 1:500;
for i = 1:500
    Yt(i) = dados(i,3);
end
step = 1:500;
for i = 1:500
    step(i) = 1;
end
