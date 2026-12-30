%=============================================================================
function [controls, result] = ti92RestoreCalculusValues(controls, values)
  controls.calculusExpression.Value = values.expression;
  controls.calculusVariable.Value = values.variable;
  controls.calculusPoint.Value = values.point;
  controls.calculusLower.Value = values.lower;
  controls.calculusUpper.Value = values.upper;
  if isfield(values, 'operation')
    controls.calculusOperation.Value = values.operation;
    controls.calculusParameter.Value = values.parameter;
  else
    controls.calculusOperation.Value = 'First derivative';
    controls.calculusParameter.Value = '6';
  end
  controls = ti92ConfigureCalculusOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
