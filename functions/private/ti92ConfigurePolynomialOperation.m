%=============================================================================
function controls = ti92ConfigurePolynomialOperation(controls)
  operation = char(controls.polynomialOperation.Value);
  labels = {'Evaluate A at x', 'Integral A', 'Fit samples A B', ...
  'Newton root near x', 'Shift A(x+p)', 'Scale A(p*x)'};
  parameterLabels = {'x', 'Const', 'Degree', 'Guess', 'p', 'p'};
  index = find(strcmp(operation, labels), 1);
  if isempty(index)
    controls.polynomialParameterLabel.Text = 'x/p';
    controls.polynomialParameter.Enable = 'off';
  else
    controls.polynomialParameterLabel.Text = parameterLabels{index};
    controls.polynomialParameter.Enable = 'on';
  end
end
%=============================================================================
