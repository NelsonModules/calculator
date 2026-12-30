%=============================================================================
function result = ti92SolverPolynomial(expression, realOnly)
  coefficients = eval(char(expression));
  if ~isnumeric(coefficients) || ~isvector(coefficients) || ...
    numel(coefficients) < 2 || any(~isfinite(coefficients(:)))
    error('calculator:Ti:solverPolynomial', 'Polynomial coefficients must be a finite vector with at least two values.');
  end
  result = roots(coefficients(:).');
  if realOnly
    tolerance = 1e-10 * max(1, max(abs(result)));
    result = real(result(abs(imag(result)) <= tolerance));
  end
end
%=============================================================================
