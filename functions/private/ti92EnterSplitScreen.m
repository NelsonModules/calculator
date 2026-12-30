%=============================================================================
function state = ti92EnterSplitScreen(state)
  fig = ancestor(state.controls.input, 'figure');
  first = ti92FindApplication(state, state.splitApp1);
  second = ti92FindApplication(state, state.splitApp2);
  if isequal(first.Page, second.Page)
    state.splitMode = 'FULL';
    state = ti92ExitSplitScreen(state, false);
    return
  end
  if ~state.splitOpen
    state.layout.NormalPosition = fig.Position;
  end
  state = ti92ReturnSplitPages(state);
  state = ti92RememberPageLayout(state, first.Page);
  state = ti92RememberPageLayout(state, second.Page);
  first.Page.Parent = state.controls.splitTabs1;
  second.Page.Parent = state.controls.splitTabs2;
  state.controls.splitTabs1.SelectedTab = first.Page;
  state.controls.splitTabs2.SelectedTab = second.Page;
  ti92UpdateApplicationTabContrast(state.controls.splitTabs1);
  ti92UpdateApplicationTabContrast(state.controls.splitTabs2);
  state.controls.tabs.Visible = 'off';
  state.controls.splitPanel1.Visible = 'on';
  state.controls.splitPanel2.Visible = 'on';
  state.splitOpen = true;
  state.appOpen = true;
  state = ti92ResizeForSplit(state);
  state = ti92LayoutSplitScreen(state);
  state = ti92UpdateSplitActive(state);
end
%=============================================================================
