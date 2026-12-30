%=============================================================================
% Build a calculator-style finite sequence without changing its index variable.
%=============================================================================
function output = Sequence(expression, variable, low, high, step)
  narginchk(4, 5);
  if nargin < 5
    step = '1';
  end
  variable = char(variable);
  if ~isvarname(variable)
    error('calculator:Ti:sequenceVariable', 'Sequence index must be a valid variable name.');
  end
  [ok, text] = ti92SymbolicSequenceEvaluate(char(expression), variable, ...
  char(string(low)), char(string(high)), char(string(step)));
  if ~ok
    error('calculator:Ti:sequenceEvaluation', text);
  end
  values = ti92SplitArguments(text(2:end - 1));
  numeric = NaN(1, numel(values));
  for k = 1:numel(values)
    numeric(k) = str2double(values{k});
  end
  if all(~isnan(numeric))
    output = numeric;
  else
    output = text;
  end
end
%=============================================================================
