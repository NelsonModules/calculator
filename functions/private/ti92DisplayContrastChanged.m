%=============================================================================
function ti92DisplayContrastChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = ti92ApplyDisplayContrast(fig.UserData, source.Value);
  state.controls.status.Text = ['CONTRAST  ', int2str(state.displayContrast), ' / 10'];
  fig.UserData = state;
end
%=============================================================================
