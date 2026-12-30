%=============================================================================
function output = ti92BasicFactorization(operation, matrix, tolerance)
  narginchk(2, 3);
  matrix = double(ti92BasicMatrixValue(matrix, 'matrix'));
  if isempty(matrix) || any(~isfinite(matrix(:)))
    error('calculator:Ti:matrixValueMatrixFactorizationRequiresFinite', 'Matrix factorization requires a finite nonempty matrix.');
  end
  if nargin < 3
    tolerance = 5e-14 * max(size(matrix)) * max(sum(abs(matrix), 2));
  elseif ~isnumeric(tolerance) || ~isscalar(tolerance) || ...
      ~isreal(tolerance) || ~isfinite(tolerance) || tolerance < 0
    error('calculator:Ti:matrixToleranceToleranceNonnegativeRealScalar', 'Tolerance must be a nonnegative real scalar.');
  end
  matrix(abs(matrix) < tolerance) = 0;
  if strcmp(operation, 'lu')
    [lowerMatrix, upperMatrix, permutation] = lu(matrix);
    output = {lowerMatrix, upperMatrix, permutation};
  else
    [orthogonal, upperMatrix] = qr(matrix);
    upperMatrix(abs(upperMatrix) < tolerance) = 0;
    output = {orthogonal, upperMatrix};
  end
end
%=============================================================================
