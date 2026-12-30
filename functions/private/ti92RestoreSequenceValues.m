%=============================================================================
function [controls, result] = ti92RestoreSequenceValues(controls, values)
  controls.sequenceExpression.Value = values.expression;
  controls.sequenceInitial.Value = values.initial;
  controls.sequenceFirst.Value = values.first;
  controls.sequenceLast.Value = values.last;
  controls.sequenceOperation.Value = values.operation;
  controls.sequenceParameter.Value = values.parameter;
  controls = ti92ConfigureSequenceOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
