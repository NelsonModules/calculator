%=============================================================================
function close = ti92FindClosingParenthesis(text, open)
  close = [];
  depth = 0;
  quote = '';
  for k = open:length(text)
    current = text(k);
    if ~isempty(quote)
      if current == quote
        quote = '';
      end
    elseif current == '"' || (current == '''' && ti92StartsQuotedText(text, k))
      quote = current;
    elseif current == '('
      depth = depth + 1;
    elseif current == ')'
      depth = depth - 1;
      if depth == 0
        close = k;
        return
      end
    end
  end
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
