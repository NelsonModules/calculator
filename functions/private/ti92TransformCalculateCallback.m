%=============================================================================
function ti92TransformCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateTransformControls(state);
  state.controls.transformOutput.Value = ti92SplitLines(text);
  if ok
    state.transformResult = result;
    state.controls.status.Text = ti92StatusText(state, 'XFORM');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
