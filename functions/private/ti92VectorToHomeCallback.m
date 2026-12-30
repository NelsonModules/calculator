%=============================================================================
function ti92VectorToHomeCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateVectorControls(state);
  state.controls.vectorOutput.Value = ti92SplitLines(text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig . UserData = state;
    return
  end
  state.vectorResult = result;
  state.controls.input.Value = [state.controls.input.Value, mat2str(result, 15)];
  state = ti92HideApplications(state);
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig . UserData = state;
end
%=============================================================================
