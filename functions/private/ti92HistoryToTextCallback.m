%=============================================================================
function ti92HistoryToTextCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  if isempty(state.entryHistory)
    state.controls.status.Text = ti92StatusText(state, 'NO HISTORY');
    fig . UserData = state;
    return
  end
  state.controls.textName.Value = 'home_history';
  state.controls.textMode.Value = 'Home';
  state.controls.textDocument.Value = state.entryHistory(:);
  count = numel(state.entryHistory);
  state.controls.textStatus.Text = ...
  [int2str(count), ' Home entries ready to replay.'];
  state = ti92ShowApplication(state, state.controls.textTab, 'TEXT');
  fig . UserData = state;
end
%=============================================================================
