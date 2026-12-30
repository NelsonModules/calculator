%=============================================================================
function text = ti92RewriteAngleUnitCalls(text, angleMode)
  text = rewriteNumericSuffix(text, char(176), 'deg', angleMode);
  text = rewriteNumericSuffix(text, char(691), 'rad', angleMode);
  names = 'deg|rad|dms';
  while true
    [starts, tokens] = regexp(text, ...
    ['(?i)(?<![.\w])(', names, ')\s*\('], 'start', 'tokens');
    if isempty(starts), return; end
    start = starts(end);
    operation = lower(tokens{end}{1});
    open = start + find(text(start:end) == '(', 1) - 1;
    close = ti92FindClosingParenthesis(text, open);
    if isempty(close), return; end
    arguments = ti92SplitArguments(text(open + 1:close - 1));
    expected = 1;
    if strcmp(operation, 'dms'), expected = 3; end
    if numel(arguments) ~= expected
      error('calculator:Ti:angleUnitSyntax', '%s requires %s argument(s).', upper(operation), num2str(expected));
    end
    if strcmp(operation, 'dms')
      argument = ['[', strjoin(arguments, ','), ']'];
    else
      argument = arguments{1};
    end
    argument = strrep(strtrim(argument), '''', '''''');
    replacement = ['calculator.AngleUnit(''', operation, ''', ''', argument, ...
      ''', ''', upper(angleMode), ''')'];
    text = [text(1:start - 1), replacement, text(close + 1:end)];
  end
end

function text = rewriteNumericSuffix(text, suffix, unit, angleMode)
  escaped = regexptranslate('escape', suffix);
  pattern = ['(?<![A-Za-z0-9_])([+-]?(?:\d+(?:\.\d*)?|\.\d+))\s*', escaped];
  replacement = ['calculator.AngleUnit(''', unit, ''', ''$1'', ''', ...
    upper(angleMode), ''')'];
  text = regexprep(text, pattern, replacement);
end
%=============================================================================
