%=============================================================================
function text = ti92RewriteFactorialOperator(text)
  while true
    position = nextFactorialPosition(text);
    if isempty(position)
      return
    end
    operandEnd = position - 1;
    while operandEnd >= 1 && isspace(text(operandEnd))
      operandEnd = operandEnd - 1;
    end
    if operandEnd < 1
      error('calculator:Ti:factorialSyntax', 'Factorial requires a preceding expression.');
    end
    operandStart = ti92PostfixOperandStart(text, operandEnd, ...
      'calculator:Ti:factorialSyntax', 'Factorial');
    operand = strtrim(text(operandStart:operandEnd));
    replacement = ['factorial(', operand, ')'];
    text = [text(1:operandStart - 1), replacement, text(position + 1:end)];
  end
end

function position = nextFactorialPosition(text)
  position = [];
  [segments, quoted] = ti92ExpressionSegments(text);
  offset = 0;
  for segmentIndex = 1:numel(segments)
    segment = segments{segmentIndex};
    if ~quoted(segmentIndex)
      candidates = find(segment == '!');
      for k = 1:numel(candidates)
        candidate = offset + candidates(k);
        if candidate == length(text) || text(candidate + 1) ~= '='
          position = candidate;
          return
        end
      end
    end
    offset = offset + length(segment);
  end
end
%=============================================================================
