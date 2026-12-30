%=============================================================================
function result = ti92MatrixCoreOperation(A, B, command)
  elementary = {'det', 'inv', 'eig', 'rank', 'trace', 'norm', 'rref', ...
  'transpose', 'ctranspose', 'solve', 'leastsquares', 'singularvalues', ...
  'pinv', 'cond', 'null', 'orth', 'chol'};
  if any(strcmp(command, elementary))
    result = ti92MatrixElementary(A, B, command);
  else
    result = ti92MatrixAdvanced(A, B, command);
  end
end
%=============================================================================
