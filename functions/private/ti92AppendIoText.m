%=============================================================================
function state = ti92AppendIoText(state, text)
  lines = regexp(char(text), '\r\n|\n|\r', 'split');
  if isempty(lines)
    lines = {''};
  end
  for k = 1:numel(lines)
    if state.row > 8
      state.lines(1:7) = state.lines(2:8);
      state.lines{8} = repmat(' ', 1, 40);
      state.row = 8;
    end
    state = ti92WriteIoText(state, state.row, 1, lines{k});
    state.row = state.row + 1;
  end
end
%=============================================================================
