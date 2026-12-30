%=============================================================================
function matrix = ti92PolynomialCompanion(coefficients)
  if numel(coefficients) < 2 || coefficients(1) == 0
    error('calculator:Ti:polynomialDegreeCompanionMatrixRequiresPolynomial', 'Companion matrix requires a polynomial of degree at least one.');
  end
  degree = numel(coefficients) - 1;
  matrix = zeros(degree);
  matrix(1, :) = -coefficients(2:end) / coefficients(1);
  if degree > 1
    matrix(2:end, 1:end - 1) = eye(degree - 1);
  end
end
%=============================================================================
