%=============================================================================
function ti92FunctionKeyPressed(source, event, index)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  if ~state.customMenuEnabled
    ti92KeyPressed(state.controls.input, event, ...
    ti92FunctionKeyDefaultAction(index));
    return
  end
  definition = state.customMenuDefinitions(index);
  state.controls.customMenuPopup.Title = [definition.title, ' - F', num2str(index)];
  state.controls.customMenuItems.Items = definition.items;
  state.controls.customMenuItems.Value = definition.items{1};
  state.controls.customMenuPopup.Visible = 'on';
  state.controls.status.Text = ti92StatusText(state, 'CUSTOM');
  fig.UserData = state;
end
%=============================================================================
