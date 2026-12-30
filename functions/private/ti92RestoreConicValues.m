%=============================================================================
function [controls, result] = ti92RestoreConicValues(controls, values)
  controls.conicCoefficients.Value = values.coefficients;
  controls.conicPoint.Value = values.point;
  controls.conicOperation.Value = values.operation;
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
