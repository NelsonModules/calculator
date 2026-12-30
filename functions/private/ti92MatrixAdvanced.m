%=============================================================================
function result = ti92MatrixAdvanced(A, B, command)
  if any(strcmp(command, {'poly', 'expm', 'logm', 'sqrtm', 'power', ...
      'radius', 'symmetry', 'positive'}))
    ti92RequireSquareMatrix(A, command);
  end
  if strcmp(command, 'poly')
    result = poly(A);
  elseif strcmp(command, 'expm')
    result = expm(A);
  elseif strcmp(command, 'logm')
    result = logm(A);
  elseif strcmp(command, 'sqrtm')
    result = sqrtm(A);
  elseif strcmp(command, 'power')
    result = A ^ ti92MatrixInteger(B);
  elseif strcmp(command, 'kron')
    ti92ValidateMatrixValue(B, 'Matrix B');
    result = kron(A, B);
  elseif strcmp(command, 'diag')
    result = diag(A);
  elseif strcmp(command, 'triu')
    result = triu(A);
  elseif strcmp(command, 'tril')
    result = tril(A);
  elseif strcmp(command, 'rowsum')
    result = sum(A, 2);
  elseif strcmp(command, 'colsum')
    result = sum(A, 1);
  elseif strcmp(command, 'radius')
    result = max(abs(eig(A)));
  elseif strcmp(command, 'symmetry')
    result = ti92MatrixSymmetry(A);
  elseif strcmp(command, 'positive')
    result = ti92MatrixPositiveDefinite(A);
  elseif strcmp(command, 'dimensions')
    result = size(A);
  elseif strcmp(command, 'hcat')
    ti92ValidateMatrixValue(B, 'Matrix B');
    result = [A B];
  elseif strcmp(command, 'vcat')
    ti92ValidateMatrixValue(B, 'Matrix B');
    result = [A; B];
  else
    error('calculator:Ti:matrixCommand', 'Unknown matrix command: %s', command);
  end
end

function exponent = ti92MatrixInteger(value)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || value ~= fix(value)
    error('calculator:Ti:matrixExponent', 'Matrix exponent must be an integer.');
  end
  exponent = value;
end
%=============================================================================
