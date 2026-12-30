%=============================================================================
function ti92ListOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls = ti92ConfigureListOperation(state.controls);
  fig . UserData = state;
end
%=============================================================================
