%=============================================================================
function [command, args] = ti92ParseLinkCommand(expression)
  command = '';
  args = {};
  text = strtrim(char(expression));
  lowered = lower(text);
  names = {'sendcalc', 'sendchat', 'getcalc'};
  for k = 1:numel(names)
    name = names{k};
    if ~startsWith(lowered, name) || ~ti92LinkCommandBoundary(text, name)
      continue
    end
    tail = strtrim(text(length(name) + 1:end));
    if startsWith(tail, '(') && endsWith(tail, ')')
      tail = strtrim(tail(2:end - 1));
    end
    command = name;
    if ~isempty(tail)
      args = ti92SplitArguments(tail);
    end
    return
  end
end

function valid = ti92LinkCommandBoundary(text, name)
  valid = length(text) == length(name);
  if ~valid && length(text) > length(name)
    separator = text(length(name) + 1);
    valid = separator == '(' || isspace(separator);
  end
end
%=============================================================================
