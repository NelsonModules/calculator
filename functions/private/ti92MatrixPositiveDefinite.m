%=============================================================================
function result = ti92MatrixPositiveDefinite(A)
  symmetry = ti92MatrixSymmetry(A);
  eigenvalues = eig((A + A') / 2);
  minimum = min(real(eigenvalues));
  scale = max(1, max(abs(eigenvalues)));
  tolerance = 100 * eps * scale;
  result = struct('isPositiveDefinite', ...
  symmetry.isSymmetric && minimum > tolerance, 'minimumEigenvalue', minimum, ...
  'symmetryResidual', symmetry.residual, 'tolerance', tolerance);
end
%=============================================================================
