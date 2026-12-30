%=============================================================================
function [allowed, message] = ti92VariableChangeAllowed(state, name)
  allowed = false;
  message = 'Variable not found.';
  index = find(strcmp({state.varLinkEntries.name}, name), 1);
  if isempty(index)
    return
  end
  if state.varLinkEntries(index).archived
    message = ['Unarchive ', name, ' before changing it.'];
    return
  end
  if state.varLinkEntries(index).locked
    message = ['Locked variable: ', name, '.'];
    return
  end
  allowed = true;
  message = '';
end
%=============================================================================
