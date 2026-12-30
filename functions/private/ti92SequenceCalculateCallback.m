%=============================================================================
function ti92SequenceCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSequenceControls(state);
  state.controls.sequenceOutput.Value = ti92SplitLines(text);
  if ok
    state.sequenceResult = result;
    state.controls.status.Text = ti92StatusText(state, 'SEQ');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
