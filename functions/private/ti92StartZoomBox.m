%=============================================================================
function ti92StartZoomBox(viewer, mainFigure)
  data = viewer.UserData;
  data.ZoomBoxActive = true;
  data.ZoomBoxFirst = [];
  viewer.UserData = data;
  state = mainFigure.UserData;
  ti92SetControlText(state.controls.graphTraceLabel, 'ZoomBox: 1st corner');
  state.controls.status.Text = ti92StatusText(state, 'ZOOM');
  mainFigure.UserData = state;
end
%=============================================================================
