%=============================================================================
function output = ti92BasicEigen(operation, matrix)
  narginchk(2, 2);
  matrix = double(ti92BasicMatrixValue(matrix, 'matrix'));
  if isempty(matrix) || size(matrix, 1) ~= size(matrix, 2)
    error('calculator:Ti:matrixDimensionEigenvalueOperationsRequireSquare', 'Eigenvalue operations require a square nonempty matrix.');
  elseif any(~isfinite(matrix(:)))
    error('calculator:Ti:matrixValueEigenvalueOperationsRequireFinite', 'Eigenvalue operations require finite values.');
  end
  if strcmp(operation, 'eigvl')
    output = eig(matrix).';
  else
    [output, unused] = eig(matrix);
  end
end
%=============================================================================
