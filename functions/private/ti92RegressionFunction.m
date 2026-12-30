%=============================================================================
function fn = ti92RegressionFunction(command, coefficients)
  command = ti92RegressionCommandId(command);
  coefficients = coefficients(:)';
  if any(strcmp(command, ...
      {'linear', 'quadratic', 'cubic', 'quartic', 'medianmedian'}))
    fn = @(x) polyval(coefficients, x);
  elseif strcmp(command, 'logarithmic')
    fn = @(x) coefficients(1) + coefficients(2) * log(x);
  elseif strcmp(command, 'power')
    fn = @(x) coefficients(1) * x.^coefficients(2);
  elseif strcmp(command, 'sinusoidal')
    fn = @(x) coefficients(1) * ...
    sin(coefficients(2) * x + coefficients(3)) + coefficients(4);
  elseif strcmp(command, 'logistic')
    fn = @(x) coefficients(1) ./ ...
    (1 + coefficients(2) * exp(min(700, max(-700, coefficients(3) * x)))) + ...
    coefficients(4);
  else
    fn = @(x) coefficients(1) * coefficients(2).^x;
  end
end
%=============================================================================
