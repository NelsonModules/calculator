%=============================================================================
function text = ti92RewritePercentOperator(text)
  while true
    position = find(text == '%', 1);
    if isempty(position)
      return
    end
    operandEnd = position - 1;
    while operandEnd >= 1 && isspace(text(operandEnd))
      operandEnd = operandEnd - 1;
    end
    if operandEnd < 1
      error('calculator:Ti:percentSyntax', 'Percent requires a preceding expression.');
    end
    operandStart = ti92PostfixOperandStart(text, operandEnd, ...
      'calculator:Ti:percentSyntax', 'Percent');
    operand = strtrim(text(operandStart:operandEnd));
    replacement = ['((', operand, ')/100)'];
    text = [text(1:operandStart - 1), replacement, text(position + 1:end)];
  end
end
%=============================================================================
