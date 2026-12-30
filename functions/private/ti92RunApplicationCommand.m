%=============================================================================
function [state, result] = ti92RunApplicationCommand(state, values)
  if numel(values) ~= 1 || ...
      ~(ischar(values{1}) || (isstring(values{1}) && isscalar(values{1})))
    error('calculator:Ti:systemArgumentsApplicationCommandsRequireOne', 'Application commands require one instruction string.');
  end
  [handled, state, ok, text, value] = ...
  ti92ApplicationCommand(state, char(values{1}));
  if ~handled
    error('calculator:Ti:systemOperationUnknownApplicationInstruction', 'Unknown application instruction.');
  elseif ~ok
    error('calculator:Ti:applicationCommand', text);
  elseif isempty(value)
    result = text;
  else
    result = value;
  end
end
%=============================================================================
