%=============================================================================
function [controls, result] = ti92RestorePolynomialValues(controls, values)
  controls.polynomialA.Value = values.a;
  controls.polynomialB.Value = values.b;
  controls.polynomialOperation.Value = values.operation;
  controls.polynomialParameter.Value = values.parameter;
  controls = ti92ConfigurePolynomialOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
