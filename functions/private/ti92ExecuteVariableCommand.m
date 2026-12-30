%=============================================================================
function [state, text, value] = ...
    ti92ExecuteVariableCommand(state, command, arguments)
  value = [];
  if strcmp(command, 'getfold')
    ti92RequireVariableArgumentCount(arguments, 0, 0, 'getFold');
    value = state.currentFolder;
    text = ['"', value, '"'];
  elseif any(strcmp(command, {'newfold', 'delfold', 'setfold', 'movevar'}))
    [state, text, value] = ...
    ti92VariableFolderCommand(state, command, arguments);
  elseif any(strcmp(command, {'copyvar', 'rename', 'gettype'}))
    [state, text, value] = ...
    ti92VariableDataCommand(state, command, arguments);
  else
    [state, text] = ti92VariableStateCommand(state, command, arguments);
  end
end
%=============================================================================
