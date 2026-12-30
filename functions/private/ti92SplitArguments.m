%=============================================================================
function args = ti92SplitArguments(text, delimiter)
  text = char(text);
  if nargin < 2
    delimiter = ',';
  end
  delimiter = char(delimiter);
  if length(delimiter) ~= 1
    error('calculator:Ti:argumentSeparator', 'Argument separator must be one character.');
  end
  args = {};
  startIndex = 1;
  depth = 0;
  quote = '';
  for k = 1:length(text)
    character = text(k);
    if ~isempty(quote)
      if character == quote
        quote = '';
      end
      continue
    end
    if character == '"' || (character == '''' && ti92StartsQuotedText(text, k))
      quote = character;
    elseif any(character == '([{')
      depth = depth + 1;
    elseif any(character == ')]}')
      depth = max(0, depth - 1);
    elseif character == delimiter && depth == 0
      args{end + 1} = strtrim(text(startIndex:k - 1));
      startIndex = k + 1;
    end
  end
  args{end + 1} = strtrim(text(startIndex:end));
end

function result = ti92StartsQuotedText(text, index)
  result = index == 1;
  if result
    return
  end
  previous = text(index - 1);
  result = ~(isstrprop(previous, 'alphanum') || any(previous == ['_' ')' '''']));
end
%=============================================================================
