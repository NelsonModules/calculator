%=============================================================================
function ti92SetHistoryControl(control, history)
  if any(strcmp(properties(control), 'Value'))
    displayHistory = history;
    if isempty(displayHistory)
      displayHistory = {''};
    end
    control.Value = displayHistory;
  elseif control.Position(4) > 40
    control.Text = ti92LcdHistoryText(history);
  else
    control.Text = ti92HistoryText(history);
  end
end
%=============================================================================
