%=============================================================================
function state = ti92ShowSplitHome(state)
  homePane = 0;
  if strcmp(state.splitApp1, 'Home')
    homePane = 1;
  elseif strcmp(state.splitApp2, 'Home')
    homePane = 2;
  end
  if homePane == state.splitActivePane
    state = ti92ExitSplitScreen(state, true);
  elseif homePane > 0
    state.splitActivePane = homePane;
    state = ti92UpdateSplitActive(state);
  else
    application = ti92FindApplication(state, 'Home');
    state = ti92SetSplitApplication(state, application.Page);
  end
end
%=============================================================================
