%=============================================================================
function value = ti92NormalizeBaseValue(value, baseMode)
  if nargin < 2 || isempty(baseMode)
    baseMode = 'Dec';
  end
  mode = lower(char(baseMode));
  if ~any(strcmp(mode, {'dec', 'bin', 'hex'}))
    error('calculator:Ti:baseMode', 'Unknown base mode.');
  end
  if strcmp(mode, 'dec') || ~isnumeric(value) || ...
      ~isscalar(value) || ~isreal(value) || ~isfinite(value) || ...
      value ~= fix(value)
    return
  end
  [unused, value] = ti92DisplayBaseValue(value, mode);
end
%=============================================================================
