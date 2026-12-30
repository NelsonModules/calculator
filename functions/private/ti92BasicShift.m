%=============================================================================
function output = ti92BasicShift(value, varargin)
  amount = ti92ShiftAmount(varargin{:});
  if (ischar(value) && (isrow(value) || isempty(value))) || ...
      (isstring(value) && isscalar(value))
    output = string(ti92ShiftText(char(value), amount));
  elseif isnumeric(value) && isscalar(value)
    output = ti92ShiftInteger(value, amount);
  elseif isnumeric(value) && isvector(value)
    output = ti92ShiftVector(value, amount);
  else
    error('calculator:Ti:shiftValueShiftRequiresIntegerString', 'shift requires an integer, string, or numeric vector.');
  end
end

function amount = ti92ShiftAmount(varargin)
  if numel(varargin) > 1
    error('calculator:Ti:textArgumentsShiftAcceptsOptionalAmount', 'shift accepts an optional amount.');
  end
  amount = -1;
  if ~isempty(varargin)
    amount = varargin{1};
  end
  if ~isnumeric(amount) || ~isscalar(amount) || ~isfinite(amount) || ...
      amount ~= fix(amount)
    error('calculator:Ti:shiftAmount', 'Shift amount must be an integer.');
  end
  amount = double(amount);
end

function output = ti92ShiftText(value, amount)
  count = length(value);
  if amount >= 0
    kept = value(min(count, amount) + 1:end);
    output = [kept repmat(' ', 1, count - length(kept))];
  else
    kept = value(1:max(0, count + amount));
    output = [repmat(' ', 1, count - length(kept)) kept];
  end
end

function output = ti92ShiftVector(value, amount)
  count = numel(value);
  output = nan(size(value));
  if amount >= 0
    shift = min(count, amount);
    output(1:count - shift) = value(shift + 1:count);
  else
    shift = min(count, -amount);
    output(shift + 1:count) = value(1:count - shift);
  end
end

function output = ti92ShiftInteger(value, amount)
  if ~isfinite(value) || value ~= fix(value)
    error('calculator:Ti:shiftValueIntegerShiftRequiresFinite', 'Integer shift requires a finite integer.');
  end
  value = mod(double(value) + 2 ^ 31, 2 ^ 32) - 2 ^ 31;
  output = double(bitshift(int32(value), amount));
end
%=============================================================================
