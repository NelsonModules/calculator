%=============================================================================
function [quotient, remainder] = ti92PolynomialDivide(dividend, divisor)
  dividend = ti92PolynomialTrim(dividend);
  divisor = ti92PolynomialTrim(divisor);
  if all(divisor == 0)
    error('calculator:Ti:polynomialDivisor', 'Polynomial divisor must not be zero.');
  end
  count = numel(dividend) - numel(divisor) + 1;
  if count <= 0
    quotient = 0;
    remainder = dividend;
    return
  end
  quotient = zeros(1, count);
  remainder = dividend;
  for k = 1:count
    quotient(k) = remainder(k) / divisor(1);
    remainder(k:k + numel(divisor) - 1) = ...
    remainder(k:k + numel(divisor) - 1) - quotient(k) * divisor;
  end
  quotient = ti92PolynomialTrim(quotient);
  if count >= numel(remainder)
    remainder = 0;
  else
    remainder = ti92PolynomialTrim(remainder(count + 1:end));
  end
end
%=============================================================================
