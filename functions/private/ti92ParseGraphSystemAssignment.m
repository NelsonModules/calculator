%=============================================================================
function [name, expression] = ti92ParseGraphSystemAssignment(text)
  name = '';
  expression = '';
  text = strtrim(char(text));
  arrow = strfind(text, '->');
  if numel(arrow) == 1
    expression = strtrim(text(1:arrow - 1));
    name = lower(strtrim(text(arrow + 2:end)));
    return
  end
  token = regexp(text, '^([A-Za-z][A-Za-z0-9]*)\s*=\s*(.+)$', 'tokens', 'once');
  if ~isempty(token)
    name = lower(strtrim(token{1}));
    expression = strtrim(token{2});
  end
end
%=============================================================================
