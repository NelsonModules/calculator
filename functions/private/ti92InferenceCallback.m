%=============================================================================
function ti92InferenceCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92InferenceCalculate(state.controls.statisticsX.Value, ...
  state.controls.statisticsY.Value, state.controls.inferenceMode.Value, ...
  state.controls.inferenceAlpha.Value, state.controls.inferenceParameter.Value);
  state.controls.statisticsOutput.Text = text;
  if ok
    state.controls.status.Text = ti92StatusText(state, 'STATS');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
