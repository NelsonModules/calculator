%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92MatrixInstructionCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  expression = strtrim(char(expression));
  lowered = lower(expression);
  if ~(startsWith(lowered, 'lu ') || startsWith(lowered, 'qr '))
    return
  end
  handled = true;
  [ok, message] = ti92ExecuteProgram(expression, 'TI-BASIC');
  if ok
    state = ti92RefreshVariableControls(state, '', 'Matrix factorization completed.');
    text = 'Done';
  else
    text = message;
  end
end
%=============================================================================
