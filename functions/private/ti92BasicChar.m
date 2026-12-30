%=============================================================================
function text = ti92BasicChar(value)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
      value ~= fix(value) || value < 0 || value > 255
    error('calculator:Ti:characterCode', 'Character code must be an integer from 0 through 255.');
  end
  text = string(char(value));
end
%=============================================================================
