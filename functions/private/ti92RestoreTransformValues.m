%=============================================================================
function [controls, result] = ti92RestoreTransformValues(controls, values)
  controls.transformA.Value = values.a;
  controls.transformB.Value = values.b;
  controls.transformOperation.Value = values.operation;
  controls.transformParameter.Value = values.parameter;
  controls = ti92ConfigureTransformOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
