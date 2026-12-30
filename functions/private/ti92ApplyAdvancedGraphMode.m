%=============================================================================
function state = ti92ApplyAdvancedGraphMode(state, mode, resetValues)
  state.controls.advancedGraphMode.Value = mode;
  [expression1, expression2, first, last, hint] = ti92AdvancedModeDefaults(mode);
  if resetValues
    state.controls.advancedExpression1.Value = expression1;
    state.controls.advancedExpression2.Value = expression2;
    state.controls.advancedStart.Value = first;
    state.controls.advancedEnd.Value = last;
  end
  visibility = 'off';
  if strcmp(mode, 'ODE')
    visibility = 'on';
  end
  state.controls.advancedOdeField.Visible = visibility;
  state.controls.advancedOdeMethodLabel.Visible = visibility;
  state.controls.advancedOdeMethod.Visible = visibility;
  state.controls.advancedOdeStepsLabel.Visible = visibility;
  state.controls.advancedOdeSteps.Visible = visibility;
  state.controls.advancedOutput.Text = hint;
end
%=============================================================================
