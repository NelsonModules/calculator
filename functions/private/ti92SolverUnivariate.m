%=============================================================================
function result = ti92SolverUnivariate(expression, variables, guesses, minimum, ...
  maximum, command, parameter)
  variable = ti92SolverVariableName(variables);
  guessValues = ti92SolverGuessValues(guesses);
  fn = @(value) ti92SolverScalarValue(value, expression, variable);
  if strcmp(command, 'intersection')
    fn = ti92SolverIntersectionFunction(expression, variable);
  end
  if strcmp(command, 'rootguess')
    guess = ti92SolverScalarGuess(guessValues);
    result = ti92RefineRoot(fn, fzero(fn, guess), 3);
  elseif strcmp(command, 'rootinterval')
    ti92RequireSolverRange(minimum, maximum);
    result = ti92RefineRoot(fn, fzero(fn, [minimum maximum]), 3);
  elseif strcmp(command, 'roots')
    ti92RequireSolverRange(minimum, maximum);
    result = ti92SolverRoots(fn, minimum, maximum, parameter);
  elseif any(strcmp(command, {'newton', 'secant', 'bisection', 'fixedpoint'}))
    result = ti92SolverIterations(fn, guessValues, minimum, maximum, command, parameter);
  elseif strcmp(command, 'residual')
    result = fn(ti92SolverScalarGuess(guessValues));
  elseif strcmp(command, 'verify')
    candidate = ti92SolverScalarGuess(guessValues);
    residual = fn(candidate);
    result = struct('candidate', candidate, 'residual', residual, ...
    'isRoot', abs(residual) <= 1e-8 * max(1, abs(candidate)));
  elseif strcmp(command, 'multiplicity')
    root = ti92RefineRoot(fn, fzero(fn, ti92SolverScalarGuess(guessValues)), 3);
    result = ti92SolverMultiplicity(fn, root);
  elseif strcmp(command, 'brackets')
    ti92RequireSolverRange(minimum, maximum);
    result = ti92SolverBracketScan(fn, minimum, maximum, parameter);
  elseif any(strcmp(command, {'minimum', 'maximum'}))
    ti92RequireSolverRange(minimum, maximum);
    result = ti92SolverExtremum(fn, minimum, maximum, command);
  elseif strcmp(command, 'intersection')
    result = ti92RefineRoot(fn, fzero(fn, ti92SolverScalarGuess(guessValues)), 3);
  else
    error('calculator:Ti:solverOperationUnknownScalarOperationS', 'Unknown scalar operation: %s', command);
  end
end

function variable = ti92SolverVariableName(variables)
  names = strsplit(char(variables), ',');
  variable = strtrim(names{1});
  if numel(names) ~= 1 || ~isvarname(variable)
    error('calculator:Ti:solverVariableScalarOperationsRequireOne', 'Scalar operations require one valid variable name.');
  end
end

function value = ti92SolverScalarGuess(values)
  if numel(values) ~= 1
    error('calculator:Ti:solverGuessOperationRequiresOneScalar', 'This operation requires one scalar guess.');
  end
  value = values(1);
end

function fn = ti92SolverIntersectionFunction(expression, variable)
  parts = strsplit(char(expression), ';');
  if numel(parts) ~= 2
    error('calculator:Ti:solverIntersection', 'Intersection requires two expressions separated by a semicolon.');
  end
  fn = @(value) ti92SolverScalarValue(value, ...
  ['(', strtrim(parts{1}), ')-(', strtrim(parts{2}), ')'], variable);
end
%=============================================================================
