%=============================================================================
function [command, args] = ti92ParseGraphPictureCommand(expression)
  command = '';
  args = {};
  text = strtrim(char(expression));
  lowered = lower(text);
  names = {'stopic', 'rclpic', 'rplcpic', 'andpic', 'xorpic', ...
    'cyclepic', 'newpic'};
  results = {'store', 'OR', 'Replace', 'AND', 'XOR', 'cycle', 'new'};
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
    command = results{k};
    if ~isempty(tail)
      args = ti92SplitArguments(tail);
    end
    return
  end
end
%=============================================================================
