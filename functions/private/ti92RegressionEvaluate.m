%=============================================================================
function values = ti92RegressionEvaluate(command, coefficients, x)
  command = ti92RegressionCommandId(command);
  coefficients = coefficients(:)';
  if any(strcmp(command, ...
      {'linear', 'quadratic', 'cubic', 'quartic', 'medianmedian'}))
    values = polyval(coefficients, x);
  elseif strcmp(command, 'logarithmic')
    values = coefficients(1) + coefficients(2) * log(x);
  elseif strcmp(command, 'power')
    values = coefficients(1) * x.^coefficients(2);
  elseif strcmp(command, 'sinusoidal')
    values = coefficients(1) * ...
    sin(coefficients(2) * x + coefficients(3)) + coefficients(4);
  elseif strcmp(command, 'logistic')
    exponent = min(700, max(-700, coefficients(3) * x));
    values = coefficients(1) ./ ...
    (1 + coefficients(2) * exp(exponent)) + coefficients(4);
  else
    values = coefficients(1) * coefficients(2).^x;
  end
end
%=============================================================================
