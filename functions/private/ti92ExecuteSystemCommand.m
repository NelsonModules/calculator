%=============================================================================
function [state, text, value] = ...
    ti92ExecuteSystemCommand(state, command, arguments)
  value = [];
  if strcmp(command, 'getconfg')
    ti92RequireVariableArgumentCount(arguments, 0, 0, 'getConfg');
    value = ti92CalculatorConfiguration(state);
  elseif strcmp(command, 'getmode')
    ti92RequireVariableArgumentCount(arguments, 1, 1, 'getMode');
    mode = ti92GraphDrawingTextArgument(arguments{1});
    value = ti92GetMode(state, mode);
  elseif strcmp(command, 'setmode')
    [state, value] = ti92SetModeCommand(state, arguments);
  elseif strcmp(command, 'getunits')
    ti92RequireVariableArgumentCount(arguments, 0, 0, 'getUnits');
    value = ti92UnitSettingsList(state);
  elseif strcmp(command, 'setunits')
    ti92RequireVariableArgumentCount(arguments, 1, 1, 'setUnits');
    [state, value] = ti92SetUnitsCommand(state, arguments{1});
  else
    [state, value] = ti92SwitchCommand(state, arguments);
  end
  text = ti92SystemCommandText(value);
end

function text = ti92SystemCommandText(value)
  if ischar(value) || (isstring(value) && isscalar(value))
    text = ['"', char(value), '"'];
  else
    text = ti92FormatValue(value);
  end
end
%=============================================================================
