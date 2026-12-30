%=============================================================================
function text = ti92LcdHistoryText(history)
  first = max(1, numel(history) - 5);
  lines = history(first:end);
  for k = 1:numel(lines)
    line = char(lines{k});
    if length(line) > 66
      line = [line(1:63), '...'];
    end
    lines{k} = line;
  end
  text = strjoin(lines, sprintf('\n'));
end
%=============================================================================
