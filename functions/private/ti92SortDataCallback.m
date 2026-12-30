%=============================================================================
function ti92SortDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    state.controls.dataTable.Data = sortrows(state.controls.dataTable.Data, 1);
    state.controls.dataStatus.Text = 'Sorted by c1';
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  catch e
    state.controls.dataStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
