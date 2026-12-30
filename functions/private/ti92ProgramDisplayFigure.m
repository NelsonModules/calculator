%=============================================================================
function ti92ProgramDisplayFigure(screenName)
  if evalin('base', 'exist(''ti92__programFigure'', ''var'')') == 0
    return
  end
  fig = evalin('base', 'ti92__programFigure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  if strcmp(screenName, 'home')
    state = ti92HideApplications(state);
    state.controls.status.Text = ti92StatusText(state, 'MAIN');
  elseif any(strcmp(screenName, {'tbl', 'table'}))
    state = ti92ConfigureTableForGraphMode(state);
    state = ti92ShowApplication(state, state.controls.tableTab, 'TABLE');
  else
    state = ti92OpenGraphMode(state);
  end
  fig.UserData = state;
end
%=============================================================================
