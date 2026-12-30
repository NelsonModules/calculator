%=============================================================================
function [state, value] = ti92GetProgramGraphVariable(state, values)
  if numel(values) ~= 1
    error('calculator:Ti:systemArgumentsGraphVariableQueryRequires', 'A graph-variable query requires one name.');
  end
  value = ti92GraphSystemValue(state, lower(char(values{1})));
end
%=============================================================================
