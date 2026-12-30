%=============================================================================
function text = ti92RewriteAngleCalls(text, angleMode)
  names = {'p4rx', 'p4ry', 'r4pr', 'r4pq'};
  searchFrom = 1;
  while searchFrom <= length(text)
    [start, operation] = nextAngleCall(text, names, searchFrom);
    if isempty(start)
      return
    end
    open = start + find(text(start:end) == '(', 1) - 1;
    close = ti92FindClosingParenthesis(text, open);
    if isempty(close)
      return
    end
    args = ti92SplitArguments(text(open + 1:close - 1));
    if numel(args) ~= 2
      searchFrom = close + 1;
      continue
    end
    values = {quoteAngle(args{1}), quoteAngle(args{2})};
    replacement = ['calculator.Angle(''', operation, ''', ', ...
      strjoin(values, ', '), ', ''', upper(angleMode), ''')'];
    text = [text(1:start - 1), replacement, text(close + 1:end)];
    searchFrom = start + length(replacement);
  end
end

function [start, operation] = nextAngleCall(text, names, searchFrom)
  positions = inf(size(names));
  [segments, quoted] = ti92ExpressionSegments(text);
  offset = 0;
  for segmentIndex = 1:numel(segments)
    segment = segments{segmentIndex};
    if ~quoted(segmentIndex)
      for k = 1:numel(names)
        found = regexp(segment, ['(?i)(?<![.\w])', names{k}, '\s*\('], ...
        'start', 'once');
        globalPosition = found + offset;
        if ~isempty(found) && globalPosition >= searchFrom
          positions(k) = min(positions(k), globalPosition);
        end
      end
    end
    offset = offset + length(segment);
  end
  [start, index] = min(positions);
  if isinf(start)
    start = [];
    operation = '';
  else
    operation = names{index};
  end
end

function value = quoteAngle(value)
  value = strrep(strtrim(value), '''', '''''');
  value = ['''', value, ''''];
end
%=============================================================================
