%=============================================================================
function ti92SymbolicDropdownCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  command = ti92SymbolicOperationCommand(state.controls.symbolicOperation.Value);
  ti92SymbolicCommand(source, command);
end
%=============================================================================
