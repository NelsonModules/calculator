%=============================================================================
function output = ti92BasicSimult(coefficients, constants, tolerance)
  narginchk(2, 3);
  coefficients = double(ti92BasicMatrixValue(coefficients, 'coefficient matrix'));
  constants = double(ti92BasicMatrixValue(constants, 'constant matrix'));
  if isempty(coefficients) || size(coefficients, 1) ~= size(coefficients, 2)
    error('calculator:Ti:matrixDimensionCoefficientMatrixSquareNonempty', 'The coefficient matrix must be square and nonempty.');
  elseif size(constants, 1) ~= size(coefficients, 1)
    error('calculator:Ti:matrixDimensionConstantMatrixHaveOne', 'The constant matrix must have one row per equation.');
  elseif any(~isfinite(coefficients(:))) || any(~isfinite(constants(:)))
    error('calculator:Ti:matrixValueSimultRequiresFiniteNumeric', 'simult requires finite numeric values.');
  end
  if nargin < 3
    tolerance = 5e-14 * max(size(coefficients)) * ...
      max(sum(abs(coefficients), 2));
  elseif ~isnumeric(tolerance) || ~isscalar(tolerance) || ...
      ~isreal(tolerance) || ~isfinite(tolerance) || tolerance < 0
    error('calculator:Ti:matrixToleranceToleranceNonnegativeRealScalar', 'Tolerance must be a nonnegative real scalar.');
  end
  coefficients(abs(coefficients) < tolerance) = 0;
  constants(abs(constants) < tolerance) = 0;
  if rcond(coefficients) <= eps(class(coefficients))
    error('calculator:Ti:matrixSingular', 'The coefficient matrix must be nonsingular.');
  end
  output = coefficients \ constants;
end
%=============================================================================
