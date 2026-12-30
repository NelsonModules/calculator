%=============================================================================
function [state, text, value] = ...
    ti92VariableFolderCommand(state, command, arguments)
  value = [];
  state = ti92RefreshVariableControls(state, '', '');
  if strcmp(command, 'newfold')
    ti92RequireVariableArgumentCount(arguments, 1, 1, 'NewFold');
    folder = ti92FolderName(arguments{1});
    if any(strcmp(state.varLinkFolders, folder))
      error('calculator:Ti:folderExists', 'Folder already exists: %s.', folder);
    end
    state.varLinkFolders{end + 1} = folder;
    state.currentFolder = folder;
    text = 'Done';
  elseif strcmp(command, 'delfold')
    ti92RequireVariableArgumentCount(arguments, 1, inf, 'DelFold');
    folders = cellfun(@ti92FolderName, arguments, 'UniformOutput', false);
    state = ti92DeleteFolders(state, folders);
    text = 'Done';
  elseif strcmp(command, 'setfold')
    ti92RequireVariableArgumentCount(arguments, 1, 1, 'setFold');
    folder = ti92FolderName(arguments{1});
    if ~any(strcmp(state.varLinkFolders, folder))
      error('calculator:Ti:folderNotFound', 'Folder not found: %s.', folder);
    end
    value = state.currentFolder;
    state.currentFolder = folder;
    state = ti92RefreshVariableControls(state, '', ['Current folder: ', folder, '.']);
    text = ['"', value, '"'];
  else
    ti92RequireVariableArgumentCount(arguments, 3, 3, 'MoveVar');
    variable = ti92VariableNames(arguments(1), 1, 1, 'MoveVar');
    oldFolder = ti92FolderName(arguments{2});
    newFolder = ti92FolderName(arguments{3});
    state = ti92MoveVariableBetweenFolders(state, variable{1}, oldFolder, newFolder);
    text = 'Done';
  end
  state = ti92RefreshVariableControls(state, '', text);
end

function folder = ti92FolderName(argument)
  folder = ti92GraphDrawingTextArgument(argument);
  if startsWith(folder, '#')
    expression = ti92IndirectionNameExpression(folder);
    folder = calculator.Indirect('name', evalin('base', expression));
  end
  folder = lower(strtrim(folder));
  if ~isvarname(folder) || length(folder) > 8
    error('calculator:Ti:folderName', 'Folder names require 1-8 identifier characters.');
  end
end

function state = ti92DeleteFolders(state, folders)
  for k = 1:numel(folders)
    folder = folders{k};
    if strcmp(folder, 'main') || strcmp(folder, state.currentFolder)
      error('calculator:Ti:folderProtected', 'Cannot delete active or main folder: %s.', folder);
    end
    if ~any(strcmp(state.varLinkFolders, folder))
      error('calculator:Ti:folderNotFound', 'Folder not found: %s.', folder);
    end
    if any(strcmp({state.varLinkEntries.folder}, folder))
      error('calculator:Ti:folderNotEmpty', 'Folder is not empty: %s.', folder);
    end
  end
  state.varLinkFolders(ismember(state.varLinkFolders, folders)) = [];
end

function state = ...
    ti92MoveVariableBetweenFolders(state, variable, oldFolder, newFolder)
  index = find(strcmp({state.varLinkEntries.name}, variable), 1);
  if isempty(index) || ~strcmp(state.varLinkEntries(index).folder, oldFolder)
    error('calculator:Ti:variableNotFoundVariableNotFoundS', 'Variable not found in %s: %s.', oldFolder, variable);
  end
  [allowed, message] = ti92VariableChangeAllowed(state, variable);
  if ~allowed
    error('calculator:Ti:variableProtected', message);
  end
  state.varLinkEntries(index).folder = newFolder;
  if ~any(strcmp(state.varLinkFolders, newFolder))
    state.varLinkFolders{end + 1} = newFolder;
  end
end
%=============================================================================
