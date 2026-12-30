%=============================================================================
function ti92GraphModeChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.graphMode = char(source.Value);
  advancedMode = ti92GraphModeAdvancedName(state.graphMode);
  if ~isempty(advancedMode)
    state = ti92ApplyAdvancedGraphMode(state, advancedMode, true);
  end
  state.controls.status.Text = ti92StatusText(state, 'MODE');
  fig . UserData = state;
end
%=============================================================================
