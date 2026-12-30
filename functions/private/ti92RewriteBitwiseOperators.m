%=============================================================================
function expression = ti92RewriteBitwiseOperators(expression, symbolicLogic)
  if nargin < 2
    symbolicLogic = false;
  end
  [segments, quoted] = ti92ExpressionSegments(char(expression));
  for k = 1:numel(segments)
    if ~quoted(k)
      segments{k} = localRewriteSegment(segments{k}, symbolicLogic);
    end
  end
  expression = strjoin(segments, '');
end

function text = localRewriteSegment(text, symbolicLogic)
  text = localRewriteGroups(text, symbolicLogic);
  text = localRewriteLevel(text, symbolicLogic);
end

function text = localRewriteGroups(text, symbolicLogic)
  position = 1;
  while position <= length(text)
    relative = find(text(position:end) == '(', 1);
    if isempty(relative)
      return
    end
    opening = position + relative - 1;
    closing = localMatchingParenthesis(text, opening);
    if isempty(closing)
      return
    end
    name = localFunctionName(text, opening);
    if ~any(strcmpi(name, {'solve', 'zeros', 'desolve'}))
      inner = localRewriteSegment(text(opening + 1:closing - 1), symbolicLogic);
      text = [text(1:opening), inner, text(closing:end)];
      closing = opening + length(inner) + 1;
    end
    position = closing + 1;
  end
end

function closing = localMatchingParenthesis(text, opening)
  closing = [];
  depth = 0;
  for k = opening:length(text)
    if text(k) == '('
      depth = depth + 1;
    elseif text(k) == ')'
      depth = depth - 1;
      if depth == 0
        closing = k;
        return
      end
    end
  end
end

function name = localFunctionName(text, opening)
  last = opening - 1;
  while last >= 1 && isspace(text(last))
    last = last - 1;
  end
  first = last;
  while first >= 1 && (isstrprop(text(first), 'alphanum') || text(first) == '_')
    first = first - 1;
  end
  name = text(first + 1:last);
end

function text = localRewriteLevel(text, symbolicLogic)
  [position, operation] = localLastOperator(text, {'or', 'xor'});
  if isempty(position)
    [position, operation] = localLastOperator(text, {'and'});
  end
  if ~isempty(position)
    left = strtrim(text(1:position - 1));
    right = strtrim(text(position + length(operation):end));
    if isempty(left) || isempty(right)
      error('calculator:Ti:bitwiseSyntaxBitwiseOperatorRequiresInteger', 'A bitwise operator requires an integer on each side.');
    end
    left = localRewriteLevel(left, symbolicLogic);
    right = localRewriteLevel(right, symbolicLogic);
    if symbolicLogic
      text = [localSymbolicName(operation), '(', left, ',', right, ')'];
    else
      text = ['calculator.Bitwise(''', operation, ''',', left, ',', right, ')'];
    end
    return
  end
  ending = regexp(text, '(?i)^\s*not\>', 'end', 'once');
  if ~isempty(ending)
    operand = strtrim(text(ending + 1:end));
    if isempty(operand)
      error('calculator:Ti:bitwiseSyntaxNotRequiresIntegerOperand', 'not requires an integer operand.');
    end
    operand = localRewriteLevel(operand, symbolicLogic);
    if symbolicLogic
      text = ['Not(', operand, ')'];
    else
      text = ['calculator.Bitwise(''not'',', operand, ')'];
    end
  elseif symbolicLogic
    text = localSymbolicRelation(text);
  end
end

function name = localSymbolicName(operation)
  names = {'and', 'or', 'xor'};
  symbolic = {'And', 'Or', 'Xor'};
  name = symbolic{strcmp(operation, names)};
end

function text = localSymbolicRelation(text)
  position = regexp(text, '~=|!=', 'start', 'once');
  if ~isempty(position)
    text = ['Ne(', strtrim(text(1:position - 1)), ',', ...
      strtrim(text(position + 2:end)), ')'];
    return
  end
  position = regexp(text, '(?<![<>=~!])=(?!=)', 'start', 'once');
  if ~isempty(position)
    text = ['Eq(', strtrim(text(1:position - 1)), ',', ...
      strtrim(text(position + 1:end)), ')'];
  end
end

function [position, operation] = localLastOperator(text, names)
  position = [];
  operation = '';
  depth = 0;
  for k = 1:length(text)
    if any(text(k) == '([{')
      depth = depth + 1;
      continue
    elseif any(text(k) == ')]}')
      depth = max(0, depth - 1);
      continue
    elseif depth ~= 0
      continue
    end
    for nameIndex = 1:numel(names)
      name = names{nameIndex};
      last = k + length(name) - 1;
      if last <= length(text) && strcmpi(text(k:last), name) && ...
          localWordBoundary(text, k - 1) && localWordBoundary(text, last + 1)
        position = k;
        operation = lower(name);
      end
    end
  end
end

function result = localWordBoundary(text, position)
  result = position < 1 || position > length(text) || ...
    ~(isstrprop(text(position), 'alphanum') || text(position) == '_');
end
%=============================================================================
