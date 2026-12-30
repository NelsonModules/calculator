%=============================================================================
function ti92GeometryDeleteObjectCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  if isempty(state.geometryObjects)
    state.controls.geometryOutput.Value = {'No construction to delete.'};
  else
    selected = char(state.controls.geometryObjectList.Value);
    items = ti92GeometryObjectItems(state.geometryObjects);
    index = find(strcmp(items, selected), 1);
    if isempty(index)
      index = numel(state.geometryObjects);
    end
    state.geometryObjects(index) = [];
    state.controls.geometryObjectList.Items = ti92GeometryObjectItems(state.geometryObjects);
    state.controls.geometryObjectList.Value = state.controls.geometryObjectList.Items{1};
    state.controls.geometryOutput.Value = {'Construction deleted.'};
  end
  state.controls.status.Text = ti92StatusText(state, 'GEOM');
  fig . UserData = state;
end
%=============================================================================
