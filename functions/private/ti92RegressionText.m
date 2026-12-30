%=============================================================================
function text = ti92RegressionText(command, coefficients, rSquared)
  command = ti92RegressionCommandId(command);
  c = coefficients(:);
  if any(strcmp(command, {'linear', 'medianmedian'}))
    text = sprintf('y = %.12g*x + %.12g\nR^2 = %.12g', c(1), c(2), rSquared);
  elseif strcmp(command, 'quadratic')
    text = sprintf('y = %.12g*x^2 + %.12g*x + %.12g\nR^2 = %.12g', ...
    c(1), c(2), c(3), rSquared);
  elseif strcmp(command, 'cubic')
    text = sprintf(['y = %.12g*x^3 + %.12g*x^2\n', ...
    '    + %.12g*x + %.12g\nR^2 = %.12g'], c(1), c(2), c(3), c(4), rSquared);
  elseif strcmp(command, 'quartic')
    text = sprintf(['y = %.12g*x^4 + %.12g*x^3\n', ...
    '    + %.12g*x^2 + %.12g*x + %.12g\nR^2 = %.12g'], ...
    c(1), c(2), c(3), c(4), c(5), rSquared);
  elseif strcmp(command, 'logarithmic')
    text = sprintf('y = %.12g + %.12g*ln(x)\nR^2 = %.12g', c(1), c(2), rSquared);
  elseif strcmp(command, 'power')
    text = sprintf('y = %.12g*x^%.12g\nR^2 = %.12g', c(1), c(2), rSquared);
  elseif strcmp(command, 'sinusoidal')
    text = sprintf(['y = %.12g*sin(%.12g*x + %.12g)\n', ...
    '    + %.12g\nR^2 = %.12g'], c(1), c(2), c(3), c(4), rSquared);
  elseif strcmp(command, 'logistic')
    text = sprintf(['y = %.12g/(1 + %.12g*exp(%.12g*x))\n', ...
    '    + %.12g\nR^2 = %.12g'], c(1), c(2), c(3), c(4), rSquared);
  else
    text = sprintf('y = %.12g*%.12g^x\nR^2 = %.12g', c(1), c(2), rSquared);
  end
end
%=============================================================================
