%=============================================================================
function root = ti92PolynomialRootNear(coefficients, guess)
  if ~isscalar(guess) || ~isfinite(guess)
    error('calculator:Ti:polynomialGuess', 'Root guess must be a finite scalar.');
  end
  root = fzero(@(x) polyval(coefficients, x), guess);
  derivative = polyder(coefficients);
  for k = 1:8
    slope = polyval(derivative, root);
    if slope == 0 || ~isfinite(slope)
      break
    end
    correction = polyval(coefficients, root) / slope;
    root = root - correction;
    if abs(correction) <= 10 * eps * max(1, abs(root))
      break
    end
  end
end
%=============================================================================
