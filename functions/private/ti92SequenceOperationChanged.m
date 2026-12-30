%=============================================================================
function ti92SequenceOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureSequenceOperation(state.controls);
  fig.UserData = state;
end
%=============================================================================
