%=============================================================================
function [controls, result] = ti92RestoreOdeAnalysisValues(controls, values)
  controls.odeAnalysisExpression.Value = values.expression;
  controls.odeAnalysisInitial.Value = values.initial;
  controls.odeAnalysisFirst.Value = values.first;
  controls.odeAnalysisLast.Value = values.last;
  controls.odeAnalysisMethod.Value = values.method;
  controls.odeAnalysisSteps.Value = values.steps;
  controls.odeAnalysisOperation.Value = values.operation;
  controls.odeAnalysisParameter.Value = values.parameter;
  controls = ti92ConfigureOdeAnalysisOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
