%=============================================================================
function [controls, result] = ti92RestoreListValues(controls, values)
  controls.listA.Value = values.a;
  controls.listB.Value = values.b;
  controls.listOperation.Value = values.operation;
  controls.listParameter.Value = values.parameter;
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
  controls = ti92ConfigureListOperation(controls);
end
%=============================================================================
