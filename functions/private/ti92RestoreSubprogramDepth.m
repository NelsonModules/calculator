%=============================================================================
function ti92RestoreSubprogramDepth(state)
  if state.exists
    assignin('base', 'ti92__subprogramDepth', state.value);
  else
    evalin('base', 'clear(''ti92__subprogramDepth'')');
  end
end
%=============================================================================
