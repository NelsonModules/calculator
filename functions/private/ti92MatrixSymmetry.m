%=============================================================================
function result = ti92MatrixSymmetry(A)
  residual = sqrt(sum(abs(A(:) - reshape(A', [], 1)).^2));
  scale = max(1, sqrt(sum(abs(A(:)).^2)));
  tolerance = 100 * eps * scale;
  result = struct('isSymmetric', residual <= tolerance, ...
  'residual', residual, 'tolerance', tolerance);
end
%=============================================================================
