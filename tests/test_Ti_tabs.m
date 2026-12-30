% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
applications = ti92ApplicationRegistry(state);
assert_isequal(numel(applications), 37);
for k = 1:numel(applications)
  assert_isfalse(isempty(applications(k).Page.Title));
  state = ti92ShowApplication(state, applications(k).Page, applications(k).Status);
  fig.UserData = state;
  assert_isequal(state.controls.tabs.SelectedTab, applications(k).Page);
  assert_isequal(applications(k).Page.Parent, state.controls.tabs);
  assert_isequal(char(state.controls.tabs.Visible), 'on');
end
state = ti92ShowApplication(state, state.controls.statisticsTab, 'DATA');
fig.UserData = state;
statisticsFirstRowTop = state.controls.statisticsX.Position(2) + ...
state.controls.statisticsX.Position(4);
statisticsGap = state.controls.statisticsTitle.Position(2) - statisticsFirstRowTop;
assert_isapprox(statisticsGap, 8 * state.layout.WindowScale, 1e-9);
state = ti92ShowApplication(state, state.controls.homeTab, 'MAIN');
fig.UserData = state;
assert_isequal(state.controls.homeTab.Title, 'Home');
assert_isequal(state.controls.graphDrawTab.Title, 'Draw');
assert_isequal(state.controls.variablesTab.Title, 'Variables');
assert_isequal(state.controls.memoryTab.Title, 'Memory');
assert_isequal(state.controls.linkTab.Title, 'Link');
assert_isequal(state.controls.toolsTab.Title, 'Apps');
assert_isequal(state.controls.homeTab.ForegroundColor, [0.08 0.12 0.13]);
assert_isequal(state.controls.graphDrawTab.ForegroundColor, [0.92 0.92 0.86]);

state = ti92ShowApplication(state, state.controls.graphDrawTab, 'DRAW');
fig.UserData = state;
fig.Position = [80 80 630 420];
feval(fig.SizeChangedFcn, fig, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.graphDrawTab);
assert_isequal(state.controls.graphDrawTab.ForegroundColor, [0.08 0.12 0.13]);
assert_isequal(state.controls.homeTab.ForegroundColor, [0.92 0.92 0.86]);
assert_isequal(state.controls.tabs.TabLocation, 'top');
assert_istrue(state.controls.tabs.Position(3) >= 220);
assert_istrue(state.controls.tabs.Position(4) >= 300);

state.controls.modeSplitMode.Value = 'LEFT-RIGHT';
state.controls.modeSplitApp1.Value = 'Graph Drawing';
state.controls.modeSplitApp2.Value = 'Variables';
fig.UserData = state;
ti92ApplySplitCallback(state.controls.modeSplitMode, []);
state = fig.UserData;
assert_isequal(state.controls.graphDrawTab.Parent, state.controls.splitTabs1);
assert_isequal(state.controls.graphDrawTab.Title, 'Draw');
assert_isequal(state.controls.graphDrawTab.ForegroundColor, [0.08 0.12 0.13]);
assert_isequal(state.controls.splitTabs1.TabLocation, 'top');
assert_isequal(state.controls.variablesTab.Parent, state.controls.splitTabs2);
assert_isequal(state.controls.variablesTab.Title, 'Variables');
assert_isequal(state.controls.variablesTab.ForegroundColor, [0.08 0.12 0.13]);
assert_isequal(state.controls.splitTabs2.TabLocation, 'top');
close(fig);
%=============================================================================
