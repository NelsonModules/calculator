%=============================================================================
function values = ti92SolverGuessValues(text)
  source = strtrim(char(text));
  if isempty(source)
    error('calculator:Ti:solverGuessAtLeastOneGuess', 'At least one guess is required.');
  end
  if source(1) == '['
    values = eval(source);
  else
    values = eval(['[', source, ']']);
  end
  if ~isnumeric(values) || ~isvector(values) || isempty(values) || ...
    any(~isfinite(values(:)))
    error('calculator:Ti:solverGuessGuessesFiniteNumericVector', 'Guesses must be a finite numeric vector.');
  end
  values = values(:).';
end
%=============================================================================
