%=============================================================================
function [state, value] = ti92SetProgramGraphVariable(state, values)
  if numel(values) ~= 2
    error('calculator:Ti:systemArgumentsGraphVariableAssignmentRequires', 'A graph-variable assignment requires a name and value.');
  end
  name = lower(char(values{1}));
  value = values{2};
  state = ti92SetGraphSystemValue(state, name, value);
end
%=============================================================================
