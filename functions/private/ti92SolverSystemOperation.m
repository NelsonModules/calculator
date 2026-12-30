%=============================================================================
function result = ti92SolverSystemOperation(equations, variables, guesses, command, steps)
  names = ti92SolverVariableNames(variables);
  initial = ti92SolverGuessValues(guesses);
  if numel(initial) ~= numel(names)
    error('calculator:Ti:solverGuessGuessCountMatchNumber', 'Guess count must match the number of variables.');
  end
  if any(strcmp(command, {'numericsystem', 'systemtable'}))
    [solution, table] = ti92SolveSystemNative(equations, names, initial, steps);
    if strcmp(command, 'numericsystem')
      result = solution.';
    else
      result = table;
    end
  elseif strcmp(command, 'systemresidual')
    result = ti92SystemResidual(initial, equations, names);
  elseif strcmp(command, 'systemjacobian')
    result = ti92SystemJacobian(initial, equations, names);
  else
    result = cond(ti92SystemJacobian(initial, equations, names));
  end
end
%=============================================================================
