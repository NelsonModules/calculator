%=============================================================================
function ti92TableModeChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  state.tableData = [];
  state.controls.tableOutput.Data = zeros(0, 2);
  state.controls = ti92ConfigureTableMode(state.controls, char(source.Value));
  state.controls.tableMessage.Text = [char(source.Value), ' table'];
  state.controls.status.Text = ti92StatusText(state, 'TABLE');
  fig.UserData = state;
end
%=============================================================================
