%=============================================================================
function ti92GeometryClearObjectsCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.geometryObjects = struct('type', {}, 'a', {}, 'b', {}, 'parameter', {});
  state.controls.geometryObjectList.Items = ti92GeometryObjectItems(state.geometryObjects);
  state.controls.geometryObjectList.Value = state.controls.geometryObjectList.Items{1};
  state.controls.geometryOutput.Value = {'Construction workspace cleared.'};
  state.controls.status.Text = ti92StatusText(state, 'GEOM');
  fig . UserData = state;
end
%=============================================================================
