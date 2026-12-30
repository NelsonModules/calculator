%=============================================================================
function coefficients = ti92PolynomialTrim(coefficients)
  if isempty(coefficients)
    coefficients = 0;
    return
  end
  scale = max(1, max(abs(coefficients)));
  first = find(abs(coefficients) > 100 * eps * scale, 1);
  if isempty(first)
    coefficients = 0;
  else
    coefficients = coefficients(first:end);
  end
end
%=============================================================================
