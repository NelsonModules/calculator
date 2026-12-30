%=============================================================================
function [controls, result] = ti92RestoreSolverValues(controls, values)
  controls.solverExpression.Value = values.expression;
  controls.solverVariables.Value = values.variables;
  controls.solverGuess.Value = values.guess;
  controls.solverMin.Value = values.minimum;
  controls.solverMax.Value = values.maximum;
  if isfield(values, 'operation')
    controls.solverOperation.Value = values.operation;
    controls.solverParameter.Value = values.parameter;
  else
    controls.solverOperation.Value = 'Root near guess';
    controls.solverParameter.Value = '20';
  end
  controls = ti92ConfigureSolverOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
