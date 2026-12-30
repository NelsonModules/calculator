%=============================================================================
function expression = ti92RewriteLogCalls(expression, symbolic)
  if nargin < 2
    symbolic = false;
  end
  [segments, quoted] = ti92ExpressionSegments(char(expression));
  for k = 1:numel(segments)
    if quoted(k)
      continue
    end
    text = regexprep(segments{k}, '(?i)(?<![.\w])log\s*\(', '__ti92_log10__(');
    text = regexprep(text, '(?i)(?<![.\w])ln\s*\(', '__ti92_ln__(');
    if symbolic
      text = rewriteBaseTenCalls(text);
      text = strrep(text, '__ti92_ln__(', 'log(');
    else
      text = strrep(text, '__ti92_log10__(', 'calculator.Log(''log'',');
      text = strrep(text, '__ti92_ln__(', 'calculator.Log(''ln'',');
    end
    segments{k} = text;
  end
  expression = strjoin(segments, '');
end

function text = rewriteBaseTenCalls(text)
  marker = '__ti92_log10__(';
  while true
    starts = strfind(text, marker);
    if isempty(starts)
      return
    end
    start = starts(end);
    opening = start + length(marker) - 1;
    closing = ti92FindClosingParenthesis(text, opening);
    if isempty(closing)
      return
    end
    argument = text(opening + 1:closing - 1);
    if numel(ti92SplitArguments(argument)) ~= 1
      error('calculator:Ti:logArguments', 'log requires one value.');
    end
    replacement = ['log(', argument, ',10)'];
    text = [text(1:start - 1), replacement, text(closing + 1:end)];
  end
end
%=============================================================================
