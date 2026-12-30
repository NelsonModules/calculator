%=============================================================================
function ti92SaveTextCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = strtrim(char(state.controls.textName.Value));
  try
    if ~isvarname(name)
      error('calculator:Ti:textName', 'Document name must be a valid variable name.');
    end
    [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
    if ~allowed
      error('calculator:Ti:variableProtected', message);
    end
    assignin('base', name, state.controls.textDocument.Value);
    state.controls.textStatus.Text = ['Saved as ', name];
    state.controls.status.Text = ti92StatusText(state, 'TEXT');
  catch e
    state.controls.textStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
