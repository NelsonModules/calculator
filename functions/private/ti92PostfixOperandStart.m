%=============================================================================
function start = ti92PostfixOperandStart(text, last, errorId, operatorName)
  closing = text(last);
  if closing == ')' || closing == ']'
    start = matchingOpening(text, last, closing, errorId, operatorName);
    if closing == ')'
      prefix = start - 1;
      while prefix >= 1 && isspace(text(prefix))
        prefix = prefix - 1;
      end
      while prefix >= 1 && (isletter(text(prefix)) || ...
          isstrprop(text(prefix), 'digit') || text(prefix) == '_')
        prefix = prefix - 1;
      end
      start = prefix + 1;
    end
    return
  end
  prefix = text(1:last);
  tokens = regexp(prefix, ...
  '(?:\d*\.?\d+(?:[eE][+-]?\d+)?|[A-Za-z][A-Za-z0-9_]*)\s*$', 'start');
  if isempty(tokens)
    error(errorId, [operatorName, ...
      ' requires a numeric, variable, list, matrix, or expression operand.']);
  end
  start = tokens(end);
end

function start = matchingOpening(text, last, closing, errorId, operatorName)
  opening = '(';
  if closing == ']'
    opening = '[';
  end
  depth = 0;
  start = [];
  for k = last:-1:1
    if text(k) == closing
      depth = depth + 1;
    elseif text(k) == opening
      depth = depth - 1;
      if depth == 0
        start = k;
        return
      end
    end
  end
  error(errorId, [operatorName, ...
    ' follows an expression with unmatched delimiters.']);
end
%=============================================================================
