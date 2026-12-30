%=============================================================================
function state = ti92AppendHistory(state, inputLine, outputLine)
  state.history{end + 1, 1} = inputLine;
  lines = ti92SplitLines(outputLine);
  for k = 1:numel(lines)
    state.history{end + 1, 1} = lines{k};
  end
  if numel(state.history) > 60
    state.history = state.history(end - 59:end);
  end
  ti92SetHistoryControl(state.controls.history, state.history);
end
%=============================================================================
