%=============================================================================
function output = ti92BasicRotate(value, varargin)
  amount = ti92RotationAmount(varargin{:});
  if (ischar(value) && (isrow(value) || isempty(value))) || ...
      (isstring(value) && isscalar(value))
    output = string(ti92RotateVector(char(value), amount));
  elseif isnumeric(value) && isscalar(value)
    output = ti92RotateInteger(value, amount);
  elseif isvector(value)
    output = ti92RotateVector(value, amount);
  else
    error('calculator:Ti:rotateValueRotateRequiresIntegerString', 'rotate requires an integer, string, or vector.');
  end
end

function amount = ti92RotationAmount(varargin)
  if numel(varargin) > 1
    error('calculator:Ti:textArgumentsRotateAcceptsOptionalAmount', 'rotate accepts an optional amount.');
  end
  amount = -1;
  if ~isempty(varargin)
    amount = varargin{1};
  end
  if ~isnumeric(amount) || ~isscalar(amount) || ~isfinite(amount) || ...
      amount ~= fix(amount)
    error('calculator:Ti:rotationAmount', 'Rotation amount must be an integer.');
  end
  amount = double(amount);
end

function output = ti92RotateVector(value, amount)
  count = numel(value);
  if count == 0
    output = value;
    return
  end
  split = mod(amount, count);
  order = [split + 1:count 1:split];
  output = value(order);
end

function output = ti92RotateInteger(value, amount)
  if ~isfinite(value) || value ~= fix(value)
    error('calculator:Ti:rotateValueIntegerRotationRequiresFinite', 'Integer rotation requires a finite integer.');
  end
  unsigned = uint32(mod(double(value), 2 ^ 32));
  amount = mod(amount, 32);
  if amount ~= 0
    unsigned = bitor(bitshift(unsigned, amount), bitshift(unsigned, amount - 32));
  end
  output = double(unsigned);
  if output >= 2 ^ 31
    output = output - 2 ^ 32;
  end
end
%=============================================================================
