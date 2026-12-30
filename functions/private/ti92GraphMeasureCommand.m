%=============================================================================
function ti92GraphMeasureCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    [state, expressions, labels, styles] = ti92PrepareGraphSeries(state);
    expression = strjoin(expressions, '; ');
    [ok, text, point] = ti92GraphMeasureData(expression, ...
    state.controls.xMin.Value, state.controls.xMax.Value, ...
    state.controls.graphAnalysisX.Value, command);
  catch e
    ok = false;
    text = e.message;
    point = [];
  end
  ti92SetGraphPreview(state.controls.graphPreview, text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
    if strcmp(command, 'tangent')
      state = ti92DrawGraphTangent(state, point);
    end
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
