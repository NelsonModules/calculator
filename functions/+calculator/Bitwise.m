%=============================================================================
function output = Bitwise(operation, left, varargin)
  narginchk(2, 3);
  operationName = lower(char(operation));
  if strcmp(operationName, 'not')
    if ~isempty(varargin)
      error('calculator:Ti:bitwiseArgumentsNotAcceptsOneInteger', 'not accepts one integer.');
    end
    if islogical(left)
      output = ~left;
      return
    end
    leftUnsigned = localUnsigned(left);
    result = bitxor(leftUnsigned, 4294967295);
  else
    if numel(varargin) ~= 1
      error('calculator:Ti:bitwiseArgumentsXorAcceptTwoIntegers', 'and, or, and xor accept two integers.');
    end
    right = varargin{1};
    if islogical(left) && islogical(right)
      output = localLogical(operationName, left, right);
      return
    end
    leftUnsigned = localUnsigned(left);
    rightUnsigned = localUnsigned(right);
    if strcmp(operationName, 'and')
      result = bitand(leftUnsigned, rightUnsigned);
    elseif strcmp(operationName, 'or')
      result = bitor(leftUnsigned, rightUnsigned);
    elseif strcmp(operationName, 'xor')
      result = bitxor(leftUnsigned, rightUnsigned);
    else
      error('calculator:Ti:bitwiseOperationUnknownBitwiseOperation', 'Unknown bitwise operation.');
    end
  end
  [unused, output] = ti92DisplayBaseValue(result, 'dec');
end

function output = localLogical(operation, left, right)
  if strcmp(operation, 'and')
    output = left & right;
  elseif strcmp(operation, 'or')
    output = left | right;
  elseif strcmp(operation, 'xor')
    output = xor(left, right);
  else
    error('calculator:Ti:bitwiseOperationUnknownLogicalOperation', 'Unknown logical operation.');
  end
end

function value = localUnsigned(value)
  if ~(isnumeric(value) || islogical(value)) || ~isscalar(value) || ...
      ~isreal(value) || ~isfinite(value) || value ~= fix(value)
    error('calculator:Ti:bitwiseInteger', 'Bitwise operations require finite real integer scalars.');
  end
  value = mod(double(value), 4294967296);
end
%=============================================================================
