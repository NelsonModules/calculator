%=============================================================================
function [handled, state, ok, text, value] = ti92CustomMenuCommand(state, expression)
  command = lower(strtrim(char(expression)));
  handled = any(strcmp(command, {'custmon', 'custmoff', 'clrhome', 'newprob'}));
  ok = false;
  text = '';
  value = [];
  if ~handled
    return
  end
  if strcmp(command, 'newprob')
    [state, count] = ti92NewProblem(state);
    text = ['New problem. Cleared ', num2str(count), ' variable(s).'];
  elseif strcmp(command, 'clrhome')
    state = ti92ClearHomeState(state);
    text = 'Home cleared.';
  else
    state.customMenuEnabled = strcmp(command, 'custmon');
    state.controls.customMenuToggle.Value = state.customMenuEnabled;
    state.controls.customMenuPopup.Visible = 'off';
    state = ti92RefreshFunctionKeys(state);
    if state.customMenuEnabled
      text = 'Custom menu enabled.';
    else
      text = 'Custom menu disabled.';
    end
    state.controls.customMenuStatus.Text = text;
  end
  ok = true;
end
%=============================================================================
