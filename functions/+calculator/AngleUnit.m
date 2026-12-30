%=============================================================================
function output = AngleUnit(sourceUnit, input, angleMode)
  narginchk(2, 3);
  mode = 'RAD';
  if nargin >= 3
    mode = upper(char(angleMode));
  end
  unit = lower(char(sourceUnit));
  if ~any(strcmp(unit, {'deg', 'rad', 'dms'}))
    error('calculator:Ti:angleUnit', 'Unknown source angle unit.');
  elseif ~any(strcmp(mode, {'RAD', 'DEG', 'GRAD'}))
    error('calculator:Ti:angleMode', 'Unknown angle mode.');
  end
  [value, numeric, source] = ti92AngleArgument(input);
  if numeric
    output = ti92NumericAngleUnit(unit, value, mode);
    return
  elseif strcmp(unit, 'dms')
    error('calculator:Ti:dmsValue', 'DMS input must contain three numeric values.');
  end
  [ok, output] = ti92SymbolicAngleUnitEvaluate(source, unit, mode);
  if ~ok
    error('calculator:Ti:angleUnitEvaluation', output);
  end
end
%=============================================================================
