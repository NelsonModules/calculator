%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92GraphDatabaseCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, name] = ti92ParseGraphDatabaseCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    if strcmp(command, 'store')
      [state, text] = ti92StoreGraphDatabase(state, name);
    else
      [state, text] = ti92RecallGraphDatabase(state, name);
    end
    ok = true;
  catch e
    text = e.message;
  end
end

function [command, name] = ti92ParseGraphDatabaseCommand(expression)
  command = '';
  name = '';
  text = strtrim(char(expression));
  lowered = lower(text);
  commands = {'stogdb', 'rclgdb'};
  results = {'store', 'recall'};
  for k = 1:numel(commands)
    prefix = commands{k};
    if ~startsWith(lowered, prefix) || length(text) == length(prefix)
      continue
    end
    separator = text(length(prefix) + 1);
    if separator ~= '(' && ~isspace(separator)
      continue
    end
    tail = strtrim(text(length(prefix) + 1:end));
    if startsWith(tail, '(') && endsWith(tail, ')')
      tail = strtrim(tail(2:end - 1));
    end
    command = results{k};
    name = tail;
    return
  end
end
%=============================================================================
