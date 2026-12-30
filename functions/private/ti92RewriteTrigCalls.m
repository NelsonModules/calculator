%=============================================================================
function text = ti92RewriteTrigCalls(text, angleMode)
  names = ['sin|cos|tan|asin|acos|atan|', ...
    'sinh|cosh|tanh|asinh|acosh|atanh'];
  while true
    [starts, tokens] = regexp(text, ...
    ['(?i)(?<![.\w])(', names, ')\s*\('], 'start', 'tokens');
    if isempty(starts)
      return
    end
    start = starts(end);
    operation = lower(tokens{end}{1});
    open = start + find(text(start:end) == '(', 1) - 1;
    close = ti92FindClosingParenthesis(text, open);
    if isempty(close)
      return
    end
    argument = strtrim(text(open + 1:close - 1));
    if isempty(argument)
      return
    end
    argument = strrep(argument, '''', '''''');
    replacement = ['calculator.Trig(''', operation, ''', ''', argument, ...
      ''', ''', upper(angleMode), ''')'];
    text = [text(1:start - 1), replacement, text(close + 1:end)];
  end
end
%=============================================================================
