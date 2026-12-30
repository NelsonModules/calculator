%=============================================================================
function ti92ApplyCustomMenuCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  try
    state.customMenuDefinitions = ...
    ti92ParseCustomMenuData(state.controls.customMenuTable.Data);
    state = ti92RefreshFunctionKeys(state);
    text = 'Custom menu updated.';
    state.controls.status.Text = ti92StatusText(state, 'CUSTOM');
  catch e
    text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  state.controls.customMenuStatus.Text = text;
  fig.UserData = state;
end
%=============================================================================
