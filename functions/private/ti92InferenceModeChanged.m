%=============================================================================
function ti92InferenceModeChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls = ti92ConfigureInferenceMode(state.controls);
  fig . UserData = state;
end
%=============================================================================
