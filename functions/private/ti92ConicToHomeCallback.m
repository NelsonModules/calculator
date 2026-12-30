%=============================================================================
function ti92ConicToHomeCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateConicControls(state);
  state.controls.conicOutput.Value = ti92SplitLines(text);
  if ~ok || ~isnumeric(result)
    if ok
      state.controls.conicOutput.Value = {'Only numeric results can be inserted.'};
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig . UserData = state;
    return
  end
  state.conicResult = result;
  state.controls.input.Value = [state.controls.input.Value, mat2str(result, 15)];
  state = ti92HideApplications(state);
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig . UserData = state;
end
%=============================================================================
