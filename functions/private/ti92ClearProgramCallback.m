%=============================================================================
function ti92ClearProgramCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls.programInput.Value = {''};
  state.controls.programOutput.Value = {'Program cleared.'};
  fig . UserData = state;
end
%=============================================================================
