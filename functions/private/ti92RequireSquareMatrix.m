%=============================================================================
function ti92RequireSquareMatrix(A, operation)
  if size(A, 1) ~= size(A, 2)
    error('calculator:Ti:matrixSquare', '%s requires a square matrix.', operation);
  end
end
%=============================================================================
