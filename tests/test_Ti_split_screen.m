%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isequal(state.splitMode, 'FULL');
assert_isfalse(state.splitOpen);
assert_isequal(char(state.controls.splitPanel1.Visible), 'off');
assert_isequal(char(state.controls.splitPanel2.Visible), 'off');
assert_isequal(char(state.controls.modeSplitRatio.Enable), 'off');
%=============================================================================
state.controls.modeSplitMode.Value = 'LEFT-RIGHT';
state.controls.modeSplitRatio.Value = '1:2';
state.controls.modeSplitApp1.Value = 'Home';
state.controls.modeSplitApp2.Value = 'Y= / Graph';
fig.UserData = state;
ti92ApplySplitCallback(state.controls.modeSplitMode, []);
state = fig.UserData;
assert_istrue(state.splitOpen);
assert_isequal(state.splitMode, 'LEFT-RIGHT');
assert_isequal(char(state.controls.splitPanel1.Visible), 'on');
assert_isequal(char(state.controls.splitPanel2.Visible), 'on');
assert_isequal(state.controls.homeTab.Parent, state.controls.splitTabs1);
assert_isequal(state.controls.graphTab.Parent, state.controls.splitTabs2);
assert_isapprox(state.controls.splitPanel2.Position(3) / ...
  state.controls.splitPanel1.Position(3), 2, 0.08);
screen = get(0, 'ScreenSize');
assert_istrue(fig.Position(3) <= screen(3));
assert_istrue(fig.Position(4) <= screen(4));
%=============================================================================
ti92SwitchSplitPane(state.controls.modeSplitSwitch, []);
state = fig.UserData;
assert_isequal(state.splitActivePane, 2);
state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
fig.UserData = state;
assert_isequal(state.splitApp2, 'Data/Matrix');
assert_isequal(state.controls.dataTab.Parent, state.controls.splitTabs2);
assert_isequal(state.controls.graphTab.Parent, state.controls.tabs);
state = ti92ShowApplication(state, state.controls.homeTab, 'MAIN');
fig.UserData = state;
assert_isequal(state.splitActivePane, 1);
assert_isequal(state.splitApp2, 'Data/Matrix');
ti92KeyPressed(state.controls.input, [], 'HOME');
state = fig.UserData;
assert_isfalse(state.splitOpen);
assert_isequal(state.splitMode, 'FULL');
assert_isequal(char(state.controls.tabs.Visible), 'off');
%=============================================================================
state.controls.modeSplitMode.Value = 'TOP-BOTTOM';
state.controls.modeSplitRatio.Value = '2:1';
state.controls.modeSplitApp1.Value = 'Algebra';
state.controls.modeSplitApp2.Value = 'Matrix';
  algebraChildren = state.controls.algebraTab.Children;
  algebraPositions = zeros(numel(algebraChildren), 4);
  for k = 1:numel(algebraChildren)
    algebraPositions(k, :) = algebraChildren(k).Position;
  end
fig.UserData = state;
ti92ApplySplitCallback(state.controls.modeSplitMode, []);
state = fig.UserData;
assert_istrue(state.controls.splitPanel1.Position(2) > ...
  state.controls.splitPanel2.Position(2));
assert_isapprox(state.controls.splitPanel1.Position(4) / ...
  state.controls.splitPanel2.Position(4), 2, 0.08);
assert_isequal(state.controls.algebraTab.Parent, state.controls.splitTabs1);
assert_isequal(state.controls.matrixTab.Parent, state.controls.splitTabs2);
  algebraScaledPositions = zeros(numel(algebraChildren), 4);
  for k = 1:numel(algebraChildren)
    algebraScaledPositions(k, :) = algebraChildren(k).Position;
  end
  assert_istrue(any(any(abs(algebraScaledPositions - algebraPositions) > 0.5)));
session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.splitScreen.mode, 'TOP-BOTTOM');
assert_isequal(session.splitScreen.ratio, '2:1');
state = ti92ExitSplitScreen(state, true);
  algebraRestoredPositions = zeros(numel(algebraChildren), 4);
  for k = 1:numel(algebraChildren)
    algebraRestoredPositions(k, :) = algebraChildren(k).Position;
  end
  assert_isequal(algebraRestoredPositions, algebraPositions);
fig.UserData = state;
state = ti92ApplySession(state, session);
fig.UserData = state;
assert_istrue(state.splitOpen);
assert_isequal(state.splitApp1, 'Algebra');
assert_isequal(state.splitApp2, 'Matrix');
%=============================================================================
state.controls.modeSplitMode.Value = 'LEFT-RIGHT';
state.controls.modeSplitApp1.Value = 'Matrix';
state.controls.modeSplitApp2.Value = 'Matrix';
fig.UserData = state;
ti92ApplySplitCallback(state.controls.modeSplitMode, []);
state = fig.UserData;
assert_isfalse(state.splitOpen);
assert_isequal(state.splitMode, 'FULL');
assert_isequal(char(state.controls.tabs.Visible), 'on');
assert_isequal(state.controls.tabs.SelectedTab, state.controls.matrixTab);
legacy = rmfield(session, 'splitScreen');
state = ti92ApplySession(state, legacy);
assert_isfalse(state.splitOpen);
assert_isequal(state.splitMode, 'FULL');
fig.UserData = state;
fig.Position = [80 60 840 560];
feval(fig.SizeChangedFcn, fig, []);
state = fig.UserData;
assert_isapprox(state.layout.LogicalWindowScale, 0.8, 1e-9);
assert_isapprox(state.layout.WindowScale, 0.8, 1e-9);
state.controls.modeSplitMode.Value = 'LEFT-RIGHT';
state.controls.modeSplitRatio.Value = '1:1';
state.controls.modeSplitApp1.Value = 'Home';
state.controls.modeSplitApp2.Value = 'Y= / Graph';
fig.UserData = state;
ti92ApplySplitCallback(state.controls.modeSplitMode, []);
state = fig.UserData;
assert_istrue(state.splitOpen);
state = ti92ExitSplitScreen(state, true);
fig.UserData = state;
assert_isequal(fig.Position(3:4), [840 560]);
assert_isapprox(state.controls.root.Position, ...
  [0 0 840 560] .* [1 1 state.layout.RenderScaleFactor state.layout.RenderScaleFactor], 1e-9);
close(fig);
%=============================================================================
