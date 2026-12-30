%=============================================================================
function expression = ti92RewritePowerCalls(expression, symbolic)
  if nargin < 2
    symbolic = false;
  end
  [segments, quoted] = ti92ExpressionSegments(char(expression));
  for k = 1:numel(segments)
    if quoted(k)
      continue
    end
    text = segments{k};
    if symbolic
      text = regexprep(text, ...
        '(?i)(?<![A-Za-z0-9_])e\s*\^\s*\(', 'exp(');
    else
      text = regexprep(text, '(?i)(?<![.\w])exp\s*\(', ...
        'calculator.Power(''e'',');
      text = regexprep(text, ...
        '(?i)(?<![A-Za-z0-9_])e\s*\^\s*\(', 'calculator.Power(''e'',');
      text = regexprep(text, ...
        '(?<![A-Za-z0-9_.])10\s*\^\s*\(', 'calculator.Power(''ten'',');
    end
    segments{k} = text;
  end
  expression = strjoin(segments, '');
end
%=============================================================================
