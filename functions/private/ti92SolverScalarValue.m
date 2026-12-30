%=============================================================================
function result = ti92SolverScalarValue(value, expression, variable)
  if ~isvarname(char(variable))
    error('calculator:Ti:solverVariableVariableValidIdentifier', 'Variable must be a valid identifier.');
  end
  eval([char(variable), ' = value;']);
  parts = strsplit(char(expression), '=');
  if numel(parts) == 1
    result = eval(parts{1});
  elseif numel(parts) == 2
    result = eval(parts{1}) - eval(parts{2});
  else
    error('calculator:Ti:solverEquationEquationContainsTooMany', 'Equation contains too many equal signs.');
  end
  if ~isnumeric(result) || any(~isfinite(result(:)))
    error('calculator:Ti:solverValue', 'Equation must return finite numeric values.');
  end
end
%=============================================================================
