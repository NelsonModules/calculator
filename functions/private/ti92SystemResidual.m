%=============================================================================
function residual = ti92SystemResidual(values, equations, names)
  values = values(:);
  if numel(values) ~= numel(names)
    error('calculator:Ti:solverGuessGuessCountMatchNumber', 'Guess count must match the number of variables.');
  end
  for variableIndex = 1:numel(names)
    eval([names{variableIndex}, ' = values(variableIndex);']);
  end
  rawEquations = strsplit(char(equations), ';');
  residual = [];
  for equationIndex = 1:numel(rawEquations)
    equation = strtrim(rawEquations{equationIndex});
    if isempty(equation)
      continue
    end
    parts = strsplit(equation, '=');
    if numel(parts) == 1
      value = eval(parts{1});
    elseif numel(parts) == 2
      value = eval(parts{1}) - eval(parts{2});
    else
      error('calculator:Ti:solverEquationSystemEquationContainsToo', 'A system equation contains too many equal signs.');
    end
    if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
      error('calculator:Ti:solverEquationEachSystemEquationReturn', 'Each system equation must return one finite numeric residual.');
    end
    residual(end + 1, 1) = value;
  end
  if isempty(residual)
    error('calculator:Ti:solverEquationAtLeastOneEquation', 'At least one equation is required.');
  end
end
%=============================================================================
