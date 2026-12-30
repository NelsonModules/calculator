%=============================================================================
function ti92LinkSelectionCallback(source, selected)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  data = state.controls.linkTable.Data;
  for k = 1:size(data, 1)
    data{k, 1} = logical(selected);
  end
  state.controls.linkTable.Data = data;
  if selected
    message = ['Selected ', int2str(size(data, 1)), ' variables.'];
  else
    message = 'Selection cleared.';
  end
  state.controls.linkStatus.Value = ti92SplitLines(message);
  fig.UserData = state;
end
%=============================================================================
