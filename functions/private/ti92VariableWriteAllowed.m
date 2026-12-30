%=============================================================================
function [allowed, message] = ti92VariableWriteAllowed(entries, name)
  allowed = true;
  message = '';
  if isempty(entries) || isempty(name)
    return
  end
  index = find(strcmp({entries.name}, name), 1);
  if isempty(index)
    return
  end
  if entries(index).archived
    allowed = false;
    message = ['Unarchive ', name, ' before writing it.'];
  elseif entries(index).locked
    allowed = false;
    message = ['Variable is locked: ', name, '.'];
  end
end
%=============================================================================
