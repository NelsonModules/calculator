%=============================================================================
function controls = ti92RestoreAdvancedGraphValues(controls, values)
  controls.advancedGraphMode.Value = values.mode;
  controls.advancedExpression1.Value = values.expression1;
  controls.advancedExpression2.Value = values.expression2;
  controls.advancedStart.Value = values.first;
  controls.advancedEnd.Value = values.last;
  if isfield(values, 'directionField')
    controls.advancedOdeField.Value = values.directionField;
  end
  if isfield(values, 'odeMethod')
    controls.advancedOdeMethod.Value = values.odeMethod;
  else
    controls.advancedOdeMethod.Value = 'Adaptive RK';
  end
  if isfield(values, 'odeSteps')
    controls.advancedOdeSteps.Value = values.odeSteps;
  else
    controls.advancedOdeSteps.Value = 200;
  end
  if strcmp(controls.advancedGraphMode.Value, 'ODE')
    visibility = 'on';
  else
    visibility = 'off';
  end
  controls.advancedOdeField.Visible = visibility;
  controls.advancedOdeMethodLabel.Visible = visibility;
  controls.advancedOdeMethod.Visible = visibility;
  controls.advancedOdeStepsLabel.Visible = visibility;
  controls.advancedOdeSteps.Visible = visibility;
end
%=============================================================================
