%=============================================================================
function ti92VariableSelectionChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state = ti92UpdateVariableInfo(state);
  fig . UserData = state;
end
%=============================================================================
