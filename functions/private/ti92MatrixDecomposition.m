%=============================================================================
function [result, names] = ti92MatrixDecomposition(A, command)
  if strcmp(command, 'eigvec')
    ti92RequireSquareMatrix(A, command);
    [V, D] = eig(A);
    result = {V, D};
    names = {'V', 'D'};
  elseif strcmp(command, 'lu')
    [L, U, P] = lu(A);
    result = {L, U, P};
    names = {'L', 'U', 'P'};
  elseif strcmp(command, 'qr')
    [Q, R] = qr(A);
    result = {Q, R};
    names = {'Q', 'R'};
  elseif strcmp(command, 'svd')
    [U, S, V] = svd(A);
    result = {U, S, V};
    names = {'U', 'S', 'V'};
  elseif strcmp(command, 'hess')
    ti92RequireSquareMatrix(A, command);
    [P, H] = hess(A);
    result = {P, H};
    names = {'P', 'H'};
  else
    ti92RequireSquareMatrix(A, command);
    [U, T] = schur(A);
    result = {U, T};
    names = {'U', 'T'};
  end
end
%=============================================================================
