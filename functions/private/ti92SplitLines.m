%=============================================================================
function lines = ti92SplitLines(text)
  if iscell(text) || (isstring(text) && ~isscalar(text))
    text = ti92TextAreaText(text);
  elseif ischar(text) && size(text, 1) > 1
    text = strjoin(cellstr(text), sprintf('\n'));
  end
  text = char(text);
  if isempty(text)
    lines = {''};
    return
  end
  text = strrep(text, sprintf('\r\n'), sprintf('\n'));
  text = strrep(text, sprintf('\r'), sprintf('\n'));
  parts = strsplit(text, sprintf('\n'));
  lines = parts(:);
end
%=============================================================================
