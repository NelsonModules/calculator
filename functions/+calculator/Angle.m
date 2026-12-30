%=============================================================================
function output = Angle(operation, first, second, angleMode)
  narginchk(3, 4);
  if nargin < 4
    mode = 'RAD';
  else
    mode = upper(char(angleMode));
  end
  operationName = lower(char(operation));
  if ~any(strcmp(operationName, {'p4rx', 'p4ry', 'r4pr', 'r4pq'}))
    error('calculator:Ti:angleOperation', 'Unknown coordinate conversion.');
  elseif ~any(strcmp(mode, {'RAD', 'DEG', 'GRAD'}))
    error('calculator:Ti:angleMode', 'Unknown angle mode.');
  end
  [firstValue, firstNumeric, firstText] = ti92AngleArgument(first);
  [secondValue, secondNumeric, secondText] = ti92AngleArgument(second);
  if firstNumeric && secondNumeric
    output = ti92NumericAngle(operationName, firstValue, secondValue, mode);
    return
  end
  [ok, output] = ti92SymbolicAngleEvaluate( ...
  firstText, secondText, operationName, mode);
  if ~ok
    error('calculator:Ti:angleEvaluation', output);
  end
end
%=============================================================================
