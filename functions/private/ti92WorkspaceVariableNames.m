%=============================================================================
function names = ti92WorkspaceVariableNames()
  try
    names = evalin('base', 'who');
    if isstring(names)
      names = cellstr(names);
    end
    names = names(:)';
    if isempty(names)
      names = {'(empty workspace)'};
    end
  catch
    names = {'(unavailable)'};
  end
end
%=============================================================================
