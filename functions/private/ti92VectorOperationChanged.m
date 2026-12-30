%=============================================================================
function ti92VectorOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls = ti92ConfigureVectorOperation(state.controls);
  fig . UserData = state;
end
%=============================================================================
