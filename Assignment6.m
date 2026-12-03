clc;
clear;
f=@(x)-(x-3)^2+10; %f(x)=(-x-3)^2+10-Evaluation function

x=0; %Initial state
step=1;
while true
    fx=f(x);
    left=f(x-1);
    Right=f(x+1);
    fprintf("Step %d: Current x=%d,f(x)=%.2f\n",step,x,fx);

    if left > fx
        x=x-1;
        disp("Moving to left neighbour")
    elseif Right > fx
        x=x+1;
        disp("Moving to Right neighbour")
    else
        disp("No Better neighbour found")
        disp("Local Optimum Reached")
        break
    end

    step=step+1;
end
fprintf("\nFinal State: x = %d ,f(x) = %.2f\n",x,f(x));