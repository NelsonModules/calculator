%=============================================================================
function state = ti92WriteIoText(state, row, column, text)
  lines = regexp(char(text), '\r\n|\n|\r', 'split');
  for k = 1:min(numel(lines), 9 - row)
    currentRow = row + k - 1;
    available = 41 - column;
    value = lines{k}(1:min(length(lines{k}), available));
    if ~isempty(value)
      state.lines{currentRow}(column:column + length(value) - 1) = value;
    end
  end
end
%=============================================================================
