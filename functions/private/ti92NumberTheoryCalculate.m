%=============================================================================
function [ok, text, result] = ti92NumberTheoryCalculate(aText, bText, command)
  result = [];
  try
    a = eval(char(aText));
    b = eval(char(bText));
    if strcmp(command, 'gcd')
      result = gcd(a, b);
    elseif strcmp(command, 'lcm')
      result = lcm(a, b);
    elseif strcmp(command, 'factor')
      ti92RequireNonnegativeInteger(a, 'A');
      result = factor(a);
    elseif strcmp(command, 'isprime')
      result = isprime(a);
    elseif strcmp(command, 'nchoosek')
      ti92RequireCountingPair(a, b);
      result = nchoosek(a, b);
    elseif strcmp(command, 'permutations')
      ti92RequireCountingPair(a, b);
      result = factorial(a) / factorial(a - b);
    elseif strcmp(command, 'mod')
      result = mod(a, b);
    elseif strcmp(command, 'quotient')
      if b == 0
        error('calculator:Ti:divisionByZeroBNonzero', 'B must be nonzero.');
      end
      result = fix(a / b);
    elseif strcmp(command, 'divisors')
      result = ti92Divisors(a);
    elseif strcmp(command, 'nextprime')
      result = ti92AdjacentPrime(a, 1);
    elseif strcmp(command, 'prevprime')
      result = ti92AdjacentPrime(a, -1);
    elseif strcmp(command, 'totient')
      result = ti92Totient(a);
    else
      error('calculator:Ti:numberTheoryCommand', 'Unknown number theory command: %s', command);
    end
    text = [command, ':', sprintf('\n'), ti92FormatValue(result)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function result = ti92Divisors(value)
  ti92RequirePositiveInteger(value, 'A');
  candidates = 1:floor(sqrt(value));
  lower = candidates(mod(value, candidates) == 0);
  upper = value ./ lower;
  result = unique([lower upper]);
end

function result = ti92AdjacentPrime(value, direction)
  ti92RequireNonnegativeInteger(value, 'A');
  result = value + direction;
  while result >= 2 && ~isprime(result)
    result = result + direction;
  end
  if result < 2
    error('calculator:Ti:noPreviousPrime', 'No smaller nonnegative prime exists.');
  end
end

function result = ti92Totient(value)
  ti92RequirePositiveInteger(value, 'A');
  if value == 1
    result = 1;
    return
  end
  factors = unique(factor(value));
  result = value;
  for k = 1:numel(factors)
    result = result / factors(k) * (factors(k) - 1);
  end
end

function ti92RequireCountingPair(a, b)
  ti92RequireNonnegativeInteger(a, 'A');
  ti92RequireNonnegativeInteger(b, 'B');
  if b > a
    error('calculator:Ti:countingRange', 'B must not exceed A.');
  end
end

function ti92RequirePositiveInteger(value, name)
  ti92RequireNonnegativeInteger(value, name);
  if value == 0
    error('calculator:Ti:positiveInteger', '%s must be positive.', name);
  end
end

function ti92RequireNonnegativeInteger(value, name)
  if ~isscalar(value) || ~isreal(value) || ~isfinite(value) || value < 0 || value ~= fix(value)
    error('calculator:Ti:nonnegativeInteger', '%s must be a nonnegative integer scalar.', name);
  end
end
%=============================================================================
