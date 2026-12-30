%=============================================================================
function ti92CloseCustomMenuPopup(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  state.controls.customMenuPopup.Visible = 'off';
  fig.UserData = state;
end
%=============================================================================
