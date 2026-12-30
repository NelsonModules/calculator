%=============================================================================
function [command, args] = ti92ParseSystemCommand(expression)
  command = '';
  args = {};
  text = strtrim(char(expression));
  lowered = lower(text);
  exact = {'getconfg', 'getconfg()', 'getunits', 'getunits()', ...
    'switch', 'switch()'};
  if any(strcmp(lowered, exact))
    command = regexprep(lowered, '\(\)$', '');
    return
  end
  names = {'getmode', 'setmode', 'setunits', 'switch'};
  for k = 1:numel(names)
    name = names{k};
    if ~startsWith(lowered, name) || ~ti92SystemCommandBoundary(text, name)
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

function valid = ti92SystemCommandBoundary(text, name)
  valid = length(text) == length(name);
  if ~valid && length(text) > length(name)
    separator = text(length(name) + 1);
    valid = separator == '(' || isspace(separator);
  end
end
%=============================================================================
