%=============================================================================
function ti92CalculusToHomeCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateCalculusControls(state);
  state.controls.calculusOutput.Value = ti92SplitLines(text);
  if ~ok || ~isnumeric(result)
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  state.calculusResult = result;
  state.controls.input.Value = [state.controls.input.Value, mat2str(result, 15)];
  state = ti92HideApplications(state);
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig.UserData = state;
end
%=============================================================================
