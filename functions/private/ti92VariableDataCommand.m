%=============================================================================
function [state, text, value] = ...
    ti92VariableDataCommand(state, command, arguments)
  value = [];
  state = ti92RefreshVariableControls(state, '', '');
  if strcmp(command, 'gettype')
    names = ti92VariableNames(arguments, 1, 1, 'getType');
    value = ti92VariableCalculatorType(names{1});
    text = ['"', value, '"'];
    return
  end
  names = ti92VariableNames(arguments, 2, 2, command);
  oldName = names{1};
  newName = names{2};
  if evalin('base', ['exist(''', oldName, ''', ''var'')']) == 0
    error('calculator:Ti:variableNotFoundVariableNotFoundS2', 'Variable not found: %s.', oldName);
  end
  if evalin('base', ['exist(''', newName, ''', ''var'')']) ~= 0
    error('calculator:Ti:variableExists', 'Variable already exists: %s.', newName);
  end
  if strcmp(command, 'rename')
    [allowed, message] = ti92VariableChangeAllowed(state, oldName);
    if ~allowed
      error('calculator:Ti:variableProtected', message);
    end
  end
  assignin('base', newName, evalin('base', oldName));
  if strcmp(command, 'rename')
    evalin('base', ['clear(''', oldName, ''')']);
    index = find(strcmp({state.varLinkEntries.name}, oldName), 1);
    state.varLinkEntries(index).name = newName;
  end
  state = ti92RefreshVariableControls(state, newName, 'Variable copied.');
  text = 'Done';
end

function type = ti92VariableCalculatorType(name)
  info = evalin('base', ['whos(''', name, ''')']);
  if isempty(info)
    type = 'NONE';
    return
  end
  displayType = ti92VariableType(info);
  names = {'Numeric', 'List', 'Matrix', 'Text', 'Function', ...
    'Graph DB', 'Graph Pic', 'Structure', 'Other'};
  types = {'EXPR', 'LIST', 'MAT', 'STR', 'FUNC', ...
    'GDB', 'PIC', 'DATA', 'OTHER'};
  index = find(strcmp(names, displayType), 1);
  type = types{index};
end
%=============================================================================
