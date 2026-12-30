%=============================================================================
function ti92VariableFilterChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state = ti92RefreshVariableControls(state, '', '');
  fig . UserData = state;
end
%=============================================================================
