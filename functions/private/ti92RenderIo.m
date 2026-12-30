%=============================================================================
function text = ti92RenderIo(state)
  lines = state.lines;
  for k = 1:numel(lines)
    lines{k} = regexprep(lines{k}, '\s+$', '');
  end
  last = find(~cellfun(@isempty, lines), 1, 'last');
  if isempty(last)
    text = '';
  else
    text = strjoin(lines(1:last), sprintf('\n'));
  end
end
%=============================================================================
