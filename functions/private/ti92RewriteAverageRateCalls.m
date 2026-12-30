%=============================================================================
function text = ti92RewriteAverageRateCalls(text)
  text = char(text);
  searchFrom = 1;
  while searchFrom <= length(text)
    start = regexp(text(searchFrom:end), '(?i)(?<![.\w])avgRC\s*\(', 'start', 'once');
    if isempty(start)
      return
    end
    start = start + searchFrom - 1;
    relativeOpen = find(text(start:end) == '(', 1);
    open = start + relativeOpen - 1;
    close = ti92FindClosingParenthesis(text, open);
    if isempty(close)
      return
    end
    args = ti92SplitArguments(text(open + 1:close - 1));
    [replacement, changed] = ti92AverageRateReplacement(args);
    if changed
      text = [text(1:start - 1), replacement, text(close + 1:end)];
      searchFrom = start + length(replacement);
    else
      searchFrom = close + 1;
    end
  end
end

function [replacement, changed] = ti92AverageRateReplacement(args)
  replacement = '';
  changed = false;
  if numel(args) < 2 || numel(args) > 3
    return
  end
  expression = strtrim(args{1});
  variable = strtrim(args{2});
  if ~isvarname(variable) || startsWith(expression, '@')
    return
  end
  values = {['@(', variable, ') ', expression], variable};
  if numel(args) == 3
    values{3} = strtrim(args{3});
  end
  replacement = ['avgRC(', strjoin(values, ', '), ')'];
  changed = true;
end

%=============================================================================
