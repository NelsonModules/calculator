%=============================================================================
function state = ti92ClearHomeState(state, message)
  if nargin < 2 || isempty(message)
    state.history = {};
  else
    state.history = {char(message)};
  end
  state.entryHistory = {};
  state.entryIndex = 1;
  state.answerHistory = {};
  state.lastAnswer = [];
  calculator.History('clear');
  evalin('base', 'clear(''ans'')');
  ti92SetHistoryControl(state.controls.history, state.history);
  ti92SetHistoryControl(state.controls.homeMirror, state.history);
end
%=============================================================================
