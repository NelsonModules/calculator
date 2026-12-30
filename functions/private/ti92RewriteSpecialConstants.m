%=============================================================================
function expression = ti92RewriteSpecialConstants(expression, symbolic)
  if nargin < 2
    symbolic = false;
  end
  [segments, quoted] = ti92ExpressionSegments(char(expression));
  for k = 1:numel(segments)
    if quoted(k)
      continue
    end
    text = strrep(segments{k}, char(8734), 'Inf');
    text = regexprep(text, ...
      '(?i)(?<![A-Za-z0-9_])infinity(?![A-Za-z0-9_])', 'Inf');
    text = regexprep(text, ...
      '(?<![A-Za-z0-9_])e(?![A-Za-z0-9_])', 'exp(1)');
    if symbolic
      text = regexprep(text, ...
        '(?<![A-Za-z0-9_])i(?![A-Za-z0-9_])', 'I');
      text = regexprep(text, ...
        '(?i)@n(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]?)(?![0-9])', ...
        'floor(arbint$1)');
      replacement = 'nan';
    else
      replacement = 'NaN';
    end
    segments{k} = regexprep(text, ...
      '(?i)(?<![A-Za-z0-9_])undef(?![A-Za-z0-9_])', replacement);
  end
  expression = strjoin(segments, '');
end
%=============================================================================
