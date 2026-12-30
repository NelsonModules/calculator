%=============================================================================
function [controls, result] = ti92RestoreVectorValues(controls, values)
  controls.vectorA.Value = values.a;
  controls.vectorB.Value = values.b;
  controls.vectorOperation.Value = values.operation;
  controls.vectorParameter.Value = values.parameter;
  controls = ti92ConfigureVectorOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
