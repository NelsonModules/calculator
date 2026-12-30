%=============================================================================
function result = ti92MatrixElementary(A, B, command)
  if strcmp(command, 'det')
    ti92RequireSquareMatrix(A, command);
    result = det(A);
  elseif strcmp(command, 'inv')
    ti92RequireSquareMatrix(A, command);
    result = inv(A);
  elseif strcmp(command, 'eig')
    ti92RequireSquareMatrix(A, command);
    result = eig(A);
  elseif strcmp(command, 'rank')
    result = rank(A);
  elseif strcmp(command, 'trace')
    result = trace(A);
  elseif strcmp(command, 'norm')
    result = sqrt(sum(abs(A(:)).^2));
  elseif strcmp(command, 'rref')
    result = rref(A);
  elseif strcmp(command, 'transpose')
    result = A.';
  elseif strcmp(command, 'ctranspose')
    result = A';
  elseif any(strcmp(command, {'solve', 'leastsquares'}))
    B = ti92MatrixRightSide(A, B);
    if strcmp(command, 'solve')
      ti92RequireSquareMatrix(A, command);
    end
    result = A \ B;
  elseif strcmp(command, 'singularvalues')
    result = svd(A);
  elseif strcmp(command, 'pinv')
    result = pinv(A);
  elseif strcmp(command, 'cond')
    result = cond(A);
  elseif strcmp(command, 'null')
    result = null(A);
  elseif strcmp(command, 'orth')
    result = orth(A);
  else
    ti92RequireSquareMatrix(A, command);
    result = chol(A);
  end
end

function B = ti92MatrixRightSide(A, B)
  ti92ValidateMatrixValue(B, 'Matrix B');
  if size(B, 1) ~= size(A, 1)
    error('calculator:Ti:matrixRightSide', 'Matrix B must have the same row count as matrix A.');
  end
end
%=============================================================================
