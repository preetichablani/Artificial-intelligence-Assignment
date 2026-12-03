clc;
clear;

start = 'CBA';
goal = 'ABC';
open = {start};                  %open list
parent = containers.Map;
action = containers.Map;
parent(start) = '';

step = 1;
while ~isempty(open)              %continue until open list become empty

    %calculate heuristic for every state in open list
    h = cellfun(@(x) sum(x ~= goal), open);

    [~,idx] = min(h);                %ignore actual minimum value

    s = open{idx};                    %select best state
    open(idx) = [];                   %remove selected state from open list

    %display current state and its heuristic value
    fprintf("Step %d: Current State = %s, Heuristic = %d\n", ...
        step, s, sum(s ~= goal));

    step = step+1;
    if strcmp(s, goal)
        disp("Goal State Reached")
        break
    end

    for i = 1:length(s)-1
        ns = s;
        %Swap adjacent letters
        ns([i i+1]) = ns([i+1 i]);
        if ~isKey(parent,ns)
            parent(ns) = s;
            action(ns) = sprintf("Swap %c and %c", ...
                s(i), s(i+1 ));
            open{end+1} = ns;
        end
    end
end