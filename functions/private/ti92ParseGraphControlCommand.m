%=============================================================================
function [command, args] = ti92ParseGraphControlCommand(expression)
  command = '';
  args = {};
  text = strtrim(char(expression));
  lowered = lower(text);
  noArguments = {'trace', 'dispg', 'zoombox', 'zoomstd', 'zoomtrig', 'zoomsqr', ...
    'zoomfit', 'zoomin', 'zoomout', 'zoomprev', 'zoomsto', 'zoomrcl', ...
    'zoomdec', 'zoomint', 'zoomdata'};
  if any(strcmp(lowered, noArguments))
    command = lowered;
    return
  end
  names = {'fnon', 'fnoff', 'style', 'drwctour'};
  for k = 1:numel(names)
    prefix = names{k};
    if ~startsWith(lowered, prefix)
      continue
    end
    if length(text) > length(prefix)
      separator = text(length(prefix) + 1);
      if separator ~= '(' && ~isspace(separator)
        continue
      end
    end
    tail = strtrim(text(length(prefix) + 1:end));
    if startsWith(tail, '(') && endsWith(tail, ')')
      tail = strtrim(tail(2:end - 1));
    end
    command = prefix;
    if ~isempty(tail)
      args = ti92SplitArguments(tail);
    end
    return
  end
end
%=============================================================================
