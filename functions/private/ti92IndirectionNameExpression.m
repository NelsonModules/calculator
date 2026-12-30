%=============================================================================
function expression = ti92IndirectionNameExpression(text, angleMode)
  if nargin < 2
    angleMode = ti92BasicAngleMode();
  end
  text = strtrim(char(text));
  if isempty(text) || text(1) ~= '#'
    error('calculator:Ti:indirectionSyntaxIndirectVariableNameStart', 'An indirect variable name must start with #.');
  end
  payload = strtrim(text(2:end));
  if isempty(payload)
    error('calculator:Ti:indirectionSyntaxIndirectionRequiresVariableName', 'Indirection requires a variable-name expression.');
  end
  if payload(1) == '('
    closing = localClosingParenthesis(payload);
    if closing ~= length(payload)
      error('calculator:Ti:indirectionSyntaxParenthesizedIndirectionContainOne', 'Parenthesized indirection must contain one complete expression.');
    end
    payload = strtrim(payload(2:end - 1));
  end
  if isempty(payload)
    error('calculator:Ti:indirectionSyntaxIndirectionRequiresVariableName', 'Indirection requires a variable-name expression.');
  end
  expression = ti92BasicExpression(payload, angleMode, false);
end

function closing = localClosingParenthesis(text)
  depth = 0;
  quote = '';
  closing = 0;
  k = 1;
  while k <= length(text)
    current = text(k);
    if ~isempty(quote)
      if current == quote
        if k < length(text) && text(k + 1) == quote
          k = k + 1;
        else
          quote = '';
        end
      end
    elseif localStartsQuote(text, k)
      quote = current;
    elseif current == '('
      depth = depth + 1;
    elseif current == ')'
      depth = depth - 1;
      if depth == 0
        closing = k;
        return
      elseif depth < 0
        break
      end
    end
    k = k + 1;
  end
  error('calculator:Ti:indirectionSyntaxIndirectionContainsUnbalancedParentheses', 'Indirection contains unbalanced parentheses.');
end

function result = localStartsQuote(text, position)
  if text(position) == '"'
    result = true;
    return
  elseif text(position) ~= ''''
    result = false;
    return
  end
  previous = find(~isspace(text(1:position - 1)), 1, 'last');
  result = isempty(previous) || ...
  contains('([,{=:+-*/^&|<>~;', text(previous));
end
%=============================================================================
