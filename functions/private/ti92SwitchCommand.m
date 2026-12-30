%=============================================================================
function [state, previous] = ti92SwitchCommand(state, arguments)
  ti92RequireVariableArgumentCount(arguments, 0, 1, 'switch');
  previous = state.splitActivePane;
  if ~state.splitOpen
    return
  end
  target = 3 - state.splitActivePane;
  if ~isempty(arguments)
    try
      target = evalin('base', char(arguments{1}));
    catch
      error('calculator:Ti:switchUnableEvaluateWindowNumber', 'Unable to evaluate the window number.');
    end
    if ~isnumeric(target) || ~isscalar(target) || ~isreal(target) || ...
        ~isfinite(target) || target ~= round(target) || ~any(target == [0 1 2])
      error('calculator:Ti:switchWindowNumber01', 'Window number must be 0, 1, or 2.');
    end
    if target == 0
      return
    end
  end
  state.splitActivePane = target;
  state = ti92UpdateSplitActive(state);
end
%=============================================================================
