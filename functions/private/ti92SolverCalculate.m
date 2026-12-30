%=============================================================================
function [ok, text, result] = ti92SolverCalculate(expression, variables, guesses, ...
  minimum, maximum, operation, parameter)
  result = [];
  try
    displayName = char(operation);
    command = ti92SolverOperationId(operation);
    if any(strcmp(command, {'exactsystem', 'exactscalar', 'inequality'}))
      [ok, text, result] = ti92SolverSymbolic(expression, variables, command);
      return
    elseif any(strcmp(command, {'numericsystem', 'systemtable', 'systemresidual', ...
        'systemjacobian', 'jacobiancond'}))
      result = ti92SolverSystemOperation(expression, variables, guesses, command, parameter);
    elseif any(strcmp(command, {'polyroots', 'realpolyroots'}))
      result = ti92SolverPolynomial(expression, strcmp(command, 'realpolyroots'));
    else
      result = ti92SolverUnivariate(expression, variables, guesses, minimum, ...
      maximum, command, parameter);
    end
    text = [displayName, ':', sprintf('\n'), ti92FormatSolverResult(command, result)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function [ok, text, result] = ti92SolverSymbolic(expression, variables, command)
  result = '';
  if strcmp(command, 'exactsystem')
    [ok, text] = ti92SolveSystemExact(expression, variables);
  else
    names = strsplit(char(variables), ',');
    variable = strtrim(names{1});
    symbolicCommand = 'solve';
    if strcmp(command, 'inequality')
      symbolicCommand = 'inequality';
    end
    [ok, text] = ti92SymbolicEvaluate(expression, symbolicCommand, variable, '0');
  end
  if ok
    result = text;
  end
end
%=============================================================================
