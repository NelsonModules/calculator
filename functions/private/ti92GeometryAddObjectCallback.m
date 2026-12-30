%=============================================================================
function ti92GeometryAddObjectCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, objects] = ti92GeometryAddObject(state.geometryObjects, ...
  state.controls.geometryOperation.Value, state.controls.geometryA.Value, ...
  state.controls.geometryB.Value, state.controls.geometryParameter.Value);
  state.controls.geometryOutput.Value = ti92SplitLines(text);
  if ok
    state.geometryObjects = objects;
    state.controls.geometryObjectList.Items = ti92GeometryObjectItems(objects);
    state.controls.geometryObjectList.Value = state.controls.geometryObjectList.Items{end};
    state.controls.status.Text = ti92StatusText(state, 'GEOM');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
