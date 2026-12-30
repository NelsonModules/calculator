%=============================================================================
function result = ti92IsBasicComment(line)
  line = strtrim(char(line));
  result = isempty(line) || startsWith(line, '%') || startsWith(line, '//');
  if result || line(1) ~= '#'
    return
  end
  result = length(line) == 1 || isspace(line(2));
end
%=============================================================================
