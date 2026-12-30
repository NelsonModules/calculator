%=============================================================================
function ti92RunTextCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  mode = char(state.controls.textMode.Value);
  if strcmp(mode, 'Text')
    state.controls.textStatus.Text = 'Select Home, Nelson, or TI-BASIC to run.';
    state.controls.status.Text = ti92StatusText(state, 'TEXT');
  elseif strcmp(mode, 'Home')
    [state, ok, output] = ti92RunHomeScript(fig, ...
    state.controls.textDocument.Value);
    state = ti92AppendHistory(state, ...
    ['home script: ', state.controls.textName.Value], output);
    ti92SetHistoryControl(state.controls.homeMirror, state.history);
    if ok
      state.controls.textStatus.Text = output;
      state.controls.status.Text = ti92StatusText(state, 'TEXT');
    else
      state.controls.textStatus.Text = output;
      state.controls.status.Text = ti92StatusText(state, 'ERROR');
    end
  else
    code = ti92TextAreaText(state.controls.textDocument.Value);
    [ok, output] = ti92ExecuteProgram(code, mode);
    state = ti92AppendHistory(state, ['text script: ', state.controls.textName.Value], output);
    ti92SetHistoryControl(state.controls.homeMirror, state.history);
    if ok
      state.controls.textStatus.Text = 'Script completed; output is in Home.';
      state.controls.status.Text = ti92StatusText(state, 'TEXT');
    else
      state.controls.textStatus.Text = output;
      state.controls.status.Text = ti92StatusText(state, 'ERROR');
    end
  end
  fig . UserData = state;
end
%=============================================================================
