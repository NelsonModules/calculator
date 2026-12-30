%=============================================================================
function DisplayInstruction(operation, input, angleMode)
  narginchk(2, 3);
  if nargin < 3
    angleMode = 'RAD';
  end
  [text, value, updatesAnswer] = ...
  calculator.DisplayConversion(operation, input, angleMode);
  disp(text);
  if updatesAnswer
    assignin('base', 'ans', value);
  end
end
%=============================================================================
