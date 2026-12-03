clc;
clear;

% Graph (Adjacency List)
graph. A={'B','C'};  % A is connected To B and C
graph. B={'D'};
graph. C={'E'};
graph. D={'G'};
graph. E={'G'};
graph. G={};

% Heuristic Values
h.A=6; h.B=4; h.C=5;
h.D=2; h.E=3; h.G=0;

start='A';
goal='G';

open={start};
parent=containers.Map;
parent(start)='';

disp("Best First Search Traversal: ")

while ~isempty(open)

    % Select Node With Minimum Heursitic
    hvals=cellfun(@(x) h.(x), open);  % Get Herusistic Values of Open List Nodes
    [~,idx]=min(hvals);               % Find Position Of minimum Heuristic 
    current=open{idx};                % Select The Best node
    open(idx)=[];                     % Remove Selected Node From Open List 

    disp(["Expanding Node: " current]);

    if strcmp(current,goal)
        break;
    end

    % Expand Neighbours
    for i=1:length(graph.(current))     % Visit All Neighbours
        child= graph.(current){i};

        if ~isKey(parent,child)         % Check Whether Node is Already Discovered
            parent(child)= current;     % Store its Parent Node
            open{end+1}=child;          % Add child to Open List
        end
    end
end

disp("Final Path From Start To Goal: ")

path={};       % Create an Empty cell array for storing the path
s=goal;

while ~isempty(s)        % Continue Until The Start node is Reaached
    path{end+1}=s;       % Store The Current Node In The Path
    s=parent(s);         % Move to The Parent Node
end

path=fliplr(path);        % Reverse Path To get Start-to-Goal order
disp(path)                % Display The Final Path