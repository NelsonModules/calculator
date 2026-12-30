%=============================================================================
function output = Trig(operation, input, angleMode)
  narginchk(2, 3);
  mode = 'RAD';
  if nargin >= 3
    mode = upper(char(angleMode));
  end
  operationName = lower(char(operation));
  names = {'sin', 'cos', 'tan', 'asin', 'acos', 'atan', ...
    'sinh', 'cosh', 'tanh', 'asinh', 'acosh', 'atanh'};
  if ~any(strcmp(operationName, names))
    error('calculator:Ti:trigOperation', 'Unknown trigonometric operation.');
  elseif ~any(strcmp(mode, {'RAD', 'DEG', 'GRAD'}))
    error('calculator:Ti:angleMode', 'Unknown angle mode.');
  end
  [value, numeric, source] = ti92TrigArgument(input, mode);
  if numeric
    output = ti92NumericTrig(operationName, value, mode);
    return
  end
  [ok, output] = ti92SymbolicTrigEvaluate(source, operationName, mode);
  if ~ok
    error('calculator:Ti:trigEvaluation', output);
  end
end
%=============================================================================
