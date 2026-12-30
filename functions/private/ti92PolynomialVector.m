%=============================================================================
function coefficients = ti92PolynomialVector(coefficients, name)
  if ~isnumeric(coefficients) || ~isvector(coefficients) || ...
      isempty(coefficients) || any(~isfinite(coefficients))
    error('calculator:Ti:polynomialCoefficients', '%s must be a finite numeric coefficient vector.', name);
  end
  coefficients = ti92PolynomialTrim(coefficients(:).');
end
%=============================================================================
