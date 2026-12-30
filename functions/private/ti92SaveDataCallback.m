%=============================================================================
function ti92SaveDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = strtrim(char(state.controls.dataName.Value));
  try
    if ~isvarname(name)
      error('calculator:Ti:dataNameDataNameValidVariable', 'Data name must be a valid variable name.');
    end
    [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
    if ~allowed
      error('calculator:Ti:variableProtected', message);
    end
    value = state.controls.dataTable.Data;
    if strcmp(state.controls.dataType.Value, 'List')
      value = value(:, 1);
    end
    assignin('base', name, value);
    state.controls.dataStatus.Text = ['Saved ', name];
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  catch e
    state.controls.dataStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
