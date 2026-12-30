%=============================================================================
function state = ti92UpdateTwoGraphSelection(state, active)
  state.twoGraphActive = active;
  selected = [0.56 0.66 0.48];
  inactive = [0.78 0.80 0.78];
  state.controls.twoGraphCanvas1.BackgroundColor = inactive;
  state.controls.twoGraphCanvas2.BackgroundColor = inactive;
  state.controls.(['twoGraphCanvas', num2str(active)]).BackgroundColor = selected;
  state.controls.twoGraphStatus.Text = ['Graph ', num2str(active), ' active'];
end
%=============================================================================
