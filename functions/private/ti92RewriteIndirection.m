%=============================================================================
function text = ti92RewriteIndirection(text)
  output = '';
  position = 1;
  while position <= length(text)
    if localStartsQuote(text, position)
      [token, position] = localQuotedToken(text, position);
      output = [output, token];
    elseif text(position) ~= '#'
      output = [output, text(position)];
      position = position + 1;
    else
      [operand, position] = localOperand(text, position + 1);
      operand = ti92RewriteIndirection(operand);
      output = [output, 'calculator.Indirect(''get'', ', operand, ')'];
    end
  end
  text = output;
end

function [operand, next] = localOperand(text, first)
  while first <= length(text) && isspace(text(first))
    first = first + 1;
  end
  if first > length(text)
    error('calculator:Ti:indirectionSyntaxIndirectionRequiresVariableName', 'Indirection requires a variable-name expression.');
  elseif text(first) == '('
    closing = localClosingParenthesis(text, first);
    operand = strtrim(text(first + 1:closing - 1));
    next = closing + 1;
  else
    token = regexp(text(first:end), '^[A-Za-z][A-Za-z0-9_]*', ...
    'match', 'once');
    if isempty(token)
      error('calculator:Ti:indirectionSyntaxIndirectionRequiresNameVariable', 'Indirection requires a name variable or parenthesized expression.');
    end
    operand = token;
    next = first + length(token);
  end
  if isempty(operand)
    error('calculator:Ti:indirectionSyntaxIndirectionRequiresVariableName', 'Indirection requires a variable-name expression.');
  end
end

function closing = localClosingParenthesis(text, first)
  depth = 0;
  position = first;
  while position <= length(text)
    if localStartsQuote(text, position)
      [unused, position] = localQuotedToken(text, position);
      continue
    elseif text(position) == '('
      depth = depth + 1;
    elseif text(position) == ')'
      depth = depth - 1;
      if depth == 0
        closing = position;
        return
      end
    end
    position = position + 1;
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

function [token, next] = localQuotedToken(text, first)
  quote = text(first);
  position = first + 1;
  while position <= length(text)
    if text(position) ~= quote
      position = position + 1;
    elseif position < length(text) && text(position + 1) == quote
      position = position + 2;
    else
      token = text(first:position);
      next = position + 1;
      return
    end
  end
  error('calculator:Ti:indirectionSyntaxIndirectionContainsUnterminatedText', 'Indirection contains an unterminated text value.');
end
%=============================================================================
