%=============================================================================
function expression = ti92RewriteImplicitMultiplication(expression)
  expression = strrep(char(expression), char(960), 'pi');
  [segments, quoted] = ti92ExpressionSegments(expression);
  for k = 1:numel(segments)
    if ~quoted(k)
      segments{k} = rewriteSegment(segments{k});
    end
  end
  expression = strjoin(segments, '');
end

function text = rewriteSegment(text)
  number = ['(?:0[bB][01]+|0[hH][0-9A-Fa-f]+|', ...
    '(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)'];
  identifier = '[A-Za-z_][A-Za-z0-9_]*';
  pattern = [number, '|', identifier, '|\S'];
  [starts, ends, tokens] = regexp(text, pattern, 'start', 'end', 'match');
  if numel(tokens) < 2
    return
  end
  kinds = cell(size(tokens));
  for k = 1:numel(tokens)
    kinds{k} = tokenKind(tokens{k}, number, identifier);
  end
  insertBefore = false(size(tokens));
  squareDepth = 0;
  for k = 2:numel(tokens)
    squareDepth = updateSquareDepth(squareDepth, tokens{k - 1});
    gap = text(ends(k - 1) + 1:starts(k) - 1);
    separatedElement = squareDepth > 0 && ~isempty(regexp(gap, '\s', 'once'));
    insertBefore(k) = ~separatedElement && ...
      needsMultiplication(kinds{k - 1}, kinds{k}, tokens{k});
  end
  for k = numel(tokens):-1:2
    if insertBefore(k)
      text = [text(1:starts(k) - 1), '*', text(starts(k):end)];
    end
  end
end

function kind = tokenKind(token, number, identifier)
  if ~isempty(regexp(token, ['^', number, '$'], 'once'))
    kind = 'number';
  elseif ~isempty(regexp(token, ['^', identifier, '$'], 'once'))
    kind = 'identifier';
  elseif any(token == '([')
    kind = 'open';
  elseif any(token == ')]')
    kind = 'close';
  else
    kind = 'other';
  end
end

function result = needsMultiplication(previous, current, token)
  reserved = any(strcmpi(token, {'and', 'or', 'xor'}));
  afterNumber = strcmp(previous, 'number') && ...
    any(strcmp(current, {'identifier', 'open'})) && ~reserved;
  afterGroup = strcmp(previous, 'close') && ...
    any(strcmp(current, {'number', 'identifier', 'open'})) && ~reserved;
  result = afterNumber || afterGroup;
end

function depth = updateSquareDepth(depth, token)
  if strcmp(token, '[')
    depth = depth + 1;
  elseif strcmp(token, ']')
    depth = max(0, depth - 1);
  end
end
%=============================================================================
