%=============================================================================
function [ok, text] = ti92SymbolicDisplayVector(source, operation, angleMode)
  [valid, values] = ti92DisplayVectorArguments(source);
  if ~valid || ~any(numel(values) == [2 3]) || ...
      (any(strcmp(operation, {'cylind', 'sphere'})) && numel(values) ~= 3)
    ok = false;
    text = '';
  elseif strcmp(operation, 'polar')
    [ok, text] = ti92SymbolicPolarVector(values, angleMode);
  elseif strcmp(operation, 'cylind')
    [ok, text] = ti92SymbolicCylindricalVector(values, angleMode);
  elseif strcmp(operation, 'sphere')
    [ok, text] = ti92SymbolicPolarVector(values, angleMode);
  else
    [ok, text] = ti92SymbolicRectangularVector(values, angleMode);
  end
end
%=============================================================================
