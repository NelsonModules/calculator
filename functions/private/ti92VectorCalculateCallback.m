%=============================================================================
function ti92VectorCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateVectorControls(state);
  state.controls.vectorOutput.Value = ti92SplitLines(text);
  if ok
    state.vectorResult = result;
    state.controls.status.Text = ti92StatusText(state, 'VECT');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
