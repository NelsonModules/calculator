%=============================================================================
function [state, text, value] = ti92ExecuteTableCommand(state, command, arguments)
  value = [];
  if any(strcmp(command, {'clrtbl', 'clrtable'}))
    ti92RequireTableArgumentCount(arguments, 0, 0, 'ClrTable');
    if ~strcmp(state.controls.tableMode.Value, 'Manual')
      error('calculator:Ti:clrTable', 'ClrTable requires Independent Ask mode.');
    end
    state = ti92ClearTableValues(state, 'Manual table cleared.');
    text = 'Table cleared.';
  elseif strcmp(command, 'disptbl')
    ti92RequireTableArgumentCount(arguments, 0, 0, 'DispTbl');
    state = ti92ConfigureTableForGraphMode(state);
    state = ti92ShowApplication(state, state.controls.tableTab, 'TABLE');
    text = 'Table displayed.';
  elseif strcmp(command, 'settable')
    ti92RequireTableArgumentCount(arguments, 2, 2, 'setTable');
    mode = ti92GraphDrawingTextArgument(arguments{1});
    setting = ti92GraphDrawingTextArgument(arguments{2});
    [state, value] = ti92SetTableSetting(state, mode, setting);
    text = ['"', value, '"'];
  else
    [state, value, text] = ti92BuildCommandTable(state, arguments);
  end
end

function ti92RequireTableArgumentCount(arguments, minimum, maximum, command)
  count = numel(arguments);
  if count < minimum || count > maximum
    error('calculator:Ti:tableArgumentsSExpectsSS', '%s expects %s%s argument(s).', command, num2str(minimum), ti92TableArgumentRangeSuffix(minimum, maximum));
  end
end

function suffix = ti92TableArgumentRangeSuffix(minimum, maximum)
  suffix = '';
  if minimum ~= maximum
    suffix = [' to ', num2str(maximum)];
  end
end
%=============================================================================
