%=============================================================================
function expression = ti92RewriteComplexCalls(expression)
  [segments, quoted] = ti92ExpressionSegments(expression);
  replacements = {'real', 're'; 'imag', 'im'; ...
  'conj', 'conjugate'; 'angle', 'arg'};
  for segmentIndex = 1:numel(segments)
    if quoted(segmentIndex)
      continue
    end
    for replacementIndex = 1:size(replacements, 1)
      pattern = ['(?i)(?<![.\w])', replacements{replacementIndex, 1}, '\s*\('];
      segments{segmentIndex} = regexprep(segments{segmentIndex}, pattern, ...
        [replacements{replacementIndex, 2}, '(']);
    end
  end
  expression = strjoin(segments, '');
end
%=============================================================================
