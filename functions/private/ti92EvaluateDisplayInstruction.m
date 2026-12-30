%=============================================================================
function [ok, text, value] = ti92EvaluateDisplayInstruction(expression, ...
    source, instruction, numberFormat, digits, angleMode, displayFormat)
  value = [];
  try
    input = evalin('base', expression);
    [text, converted, updatesAnswer] = calculator.DisplayConversion( ...
    instruction, input, angleMode, numberFormat, digits, displayFormat, source);
    if updatesAnswer
      value = converted;
      assignin('base', 'ans', value);
    end
    ok = true;
  catch e
    if any(strcmp(instruction, {'polar', 'rect', 'cylind', 'sphere'}))
      [symbolicOk, symbolicText] = ...
      ti92SymbolicDisplayVector(source, instruction, angleMode);
      if symbolicOk
        text = symbolicText;
        ok = true;
        return
      end
    end
    text = e.message;
    ok = false;
  end
end
%=============================================================================
