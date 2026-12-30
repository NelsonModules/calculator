%=============================================================================
function [state, text] = ti92VariableStateCommand(state, command, arguments)
  names = ti92VariableNames(arguments, 1, inf, command);
  state = ti92RefreshVariableControls(state, '', '');
  indices = ti92ExistingVariableIndices(state, names);
  if strcmp(command, 'delvar')
    for k = 1:numel(names)
      [allowed, message] = ti92VariableChangeAllowed(state, names{k});
      if ~allowed
        error('calculator:Ti:variableProtected', message);
      end
    end
    for k = 1:numel(names)
      evalin('base', ['clear(''', names{k}, ''')']);
    end
    state = ti92RefreshVariableControls(state, '', 'Variables deleted.');
  else
    state = ti92ApplyVariableFlags(state, command, indices);
    state = ti92RefreshVariableControls(state, names{end}, ...
    'Variable protection updated.');
  end
  text = 'Done';
end

function indices = ti92ExistingVariableIndices(state, names)
  indices = zeros(1, numel(names));
  for k = 1:numel(names)
    index = find(strcmp({state.varLinkEntries.name}, names{k}), 1);
    if isempty(index)
      error('calculator:Ti:variableNotFoundVariableNotFoundS2', 'Variable not found: %s.', names{k});
    end
    indices(k) = index;
  end
end

function state = ti92ApplyVariableFlags(state, command, indices)
  if strcmp(command, 'unlock') && ...
      any([state.varLinkEntries(indices).archived])
    error('calculator:Ti:variableArchived', 'Archived variables must be unarchived before unlocking.');
  end
  for index = indices
    if strcmp(command, 'archive')
      state.varLinkEntries(index).archived = true;
      state.varLinkEntries(index).locked = true;
    elseif strcmp(command, 'unarchiv')
      state.varLinkEntries(index).archived = false;
      state.varLinkEntries(index).locked = false;
    elseif strcmp(command, 'lock')
      state.varLinkEntries(index).locked = true;
    else
      state.varLinkEntries(index).locked = false;
    end
  end
end
%=============================================================================
