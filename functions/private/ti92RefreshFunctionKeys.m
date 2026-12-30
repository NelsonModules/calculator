%=============================================================================
function state = ti92RefreshFunctionKeys(state)
  for k = 1:8
    button = state.controls.functionKeys{k};
    button.Text = ['F', num2str(k)];
    button.FontSize = 10;
    if state.customMenuEnabled
      definition = state.customMenuDefinitions(k);
      button.Tooltip = strjoin(definition.items, ' | ');
      state.controls.customMenuLcdLabels{k}.Text = definition.title;
    else
      button.Tooltip = ti92FunctionKeyDefaultAction(k);
      state.controls.customMenuLcdLabels{k}.Text = ['F', num2str(k)];
    end
  end
  state = ti92SetLcdMode(state, state.lcdMode);
end
%=============================================================================
