%=============================================================================
function state = ti92SetSplitApplication(state, page)
  application = ti92FindApplication(state, page);
  firstPages = state.controls.splitTabs1.Children;
  secondPages = state.controls.splitTabs2.Children;
  if any(arrayfun(@(item) isequal(item, page), firstPages))
    state.splitActivePane = 1;
  elseif any(arrayfun(@(item) isequal(item, page), secondPages))
    state.splitActivePane = 2;
  else
    pane = state.splitActivePane;
    group = state.controls.(['splitTabs', int2str(pane)]);
    current = group.Children;
    for k = 1:numel(current)
      state = ti92RestorePageLayout(state, current(k));
      current(k).Parent = state.controls.tabs;
    end
    state = ti92RememberPageLayout(state, page);
    page.Parent = group;
    group.SelectedTab = page;
    ti92UpdateApplicationTabContrast(group);
    state.(['splitApp', int2str(pane)]) = application.Name;
    state.controls.(['modeSplitApp', int2str(pane)]).Value = application.Name;
  end
  state = ti92ScaleSplitPage(state, state.splitActivePane);
  state = ti92UpdateSplitActive(state);
end
%=============================================================================
