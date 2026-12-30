%=============================================================================
function ti92GraphAnalyzeCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    [state, expressions, labels, styles] = ti92PrepareGraphSeries(state);
    [ok, text] = ti92GraphAnalyzeData(expressions{1}, ...
    state.controls.xMin.Value, state.controls.xMax.Value, command);
  catch e
    ok = false;
    text = e.message;
  end
  ti92SetGraphPreview(state.controls.graphPreview, text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
