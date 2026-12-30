%=============================================================================
function ti92ListCommand(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateListControls(state.controls);
  state.controls.listOutput.Value = ti92SplitLines(text);
  if ok
    state.listResult = result;
    state.controls.status.Text = ti92StatusText(state, 'LIST');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
