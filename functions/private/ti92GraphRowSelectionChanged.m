%=============================================================================
function ti92GraphRowSelectionChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  data = state.controls.graphFunctionTable.Data;
  row = min(size(data, 1), max(1, round(source.Value)));
  source.Value = row;
  state.controls.graphRowEnabled.Value = ti92GraphEnabledValue(data{row, 1});
  style = char(data{row, 4});
  if ~any(strcmp(state.controls.graphStyle.Items, style))
    style = 'Line';
  end
  state.controls.graphStyle.Value = style;
  fig.UserData = state;
end

function value = ti92GraphEnabledValue(source)
  if islogical(source) || isnumeric(source)
    value = isscalar(source) && source ~= 0;
  else
    value = any(strcmpi(strtrim(char(source)), {'true', 'on', 'yes', '1'}));
  end
end
%=============================================================================
