%=============================================================================
function output = ti92MatrixTrig(operation, input)
  if size(input, 1) ~= size(input, 2)
    error('calculator:Ti:trigMatrixTrigonometricMatrixInputSquare', 'A trigonometric matrix input must be square.');
  end
  input = double(input);
  [vectors, diagonal] = eig(input);
  if rcond(vectors) <= eps * max(1, size(input, 1))
    error('calculator:Ti:trigMatrixTrigonometricMatrixInputDiagonalizable', 'A trigonometric matrix input must be diagonalizable.');
  end
  values = feval(operation, diag(diagonal));
  output = vectors * diag(values) / vectors;
  if isreal(input)
    imaginarySize = norm(imag(output), 'fro');
    realSize = max(1, norm(real(output), 'fro'));
    if imaginarySize <= 1e-12 * realSize
      output = real(output);
    end
  end
end
%=============================================================================
