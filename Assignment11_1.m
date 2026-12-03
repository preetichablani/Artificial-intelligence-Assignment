clc;
clear;

%Input and target data
X = [1,2,3,4,5];  % 1 * 5
T = [2,4,6,8,10];  % 1 * 5

%create FeedForward neutral network
net = feedforwardnet(5);

%disable training window
net.trainParam.showWindow = false;

%configure network (KEY FIX)
net = configure(net, X, T);

%output Before training
Y_before = net(X);

%train the network
net = train(net, X, T);

%Output after training
Y_after = net(X);

%display results
disp("FeedForward Neutral Network Output")
disp("Input Target Before_Training After_Training")

for i = 1:length(X)
    fprintf(" %d   %d   %.2f  %.2f\n", ...
        X(i),T(i),Y_before(i),Y_after(i));
end