%=============================================================================
function output = ti92BasicBinaryNumber(operation, first, second)
  first = ti92BasicNumericValue(first, 'first argument');
  second = ti92BasicNumericValue(second, 'second argument');
  [first, second] = ti92ExpandNumericPair(first, second);
  if any(strcmp(operation, {'intdiv', 'remain'}))
    if ~isreal(first) || ~isreal(second)
      error('calculator:Ti:numberValueSRequiresRealValues', '%s requires real values.', operation);
    end
    if strcmp(operation, 'intdiv') && any(second(:) == 0)
      error('calculator:Ti:divisionByZeroIntdivDivisorNonzero', 'intDiv divisor must be nonzero.');
    end
    quotient = zeros(size(first));
    nonzero = second ~= 0;
    quotient(nonzero) = fix(first(nonzero) ./ second(nonzero));
    if strcmp(operation, 'intdiv')
      output = quotient;
    else
      output = first - second .* quotient;
    end
  else
    output = ti92CountingFunction(operation, first, second);
  end
end

function [first, second] = ti92ExpandNumericPair(first, second)
  if isscalar(first)
    first = repmat(first, size(second));
  elseif isscalar(second)
    second = repmat(second, size(first));
  elseif ~isequal(size(first), size(second))
    error('calculator:Ti:numberDimension', 'Numeric arguments must have equal dimensions.');
  end
end

function output = ti92CountingFunction(operation, first, second)
  if ~isreal(first) || ~isreal(second) || any(~isfinite(first(:))) || ...
      any(~isfinite(second(:))) || any(first(:) ~= fix(first(:))) || ...
      any(second(:) ~= fix(second(:))) || any(first(:) < 0)
    error('calculator:Ti:countingValue', 'Counting functions require a nonnegative integer first argument and integer second argument.');
  end
  output = zeros(size(first));
  for k = 1:numel(first)
    n = double(first(k));
    r = double(second(k));
    if strcmp(operation, 'ncr')
      if r < 0 || r > n
        output(k) = 0;
      else
        r = min(r, n - r);
        output(k) = prod((n - r + 1):n) / factorial(r);
      end
    elseif r >= 0
      if r > n
        output(k) = 0;
      else
        output(k) = prod((n - r + 1):n);
      end
    else
      output(k) = 1 / prod((n + 1):(n - r));
    end
  end
end
%=============================================================================
