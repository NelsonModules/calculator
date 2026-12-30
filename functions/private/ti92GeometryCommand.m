%=============================================================================
function ti92GeometryCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92GeometryCalculate(state.controls.geometryA.Value, ...
  state.controls.geometryB.Value, command);
  state.controls.geometryOutput.Value = ti92SplitLines(text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'GEOM');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
