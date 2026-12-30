%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isequal(state.graphMode, 'Function');
assert_isequal(state.controls.modeGraphMode.Value, 'Function');

modes = {'Function', 'Parametric', 'Polar', 'Sequence', 'Differential Eq.', '3D'};
pages = {state.controls.graphTab, state.controls.advancedGraphTab, ...
state.controls.advancedGraphTab, state.controls.sequenceTab, ...
state.controls.advancedGraphTab, state.controls.surfaceTab};
for k = 1:numel(modes)
  state = fig.UserData;
  state.controls.modeGraphMode.Value = modes{k};
  fig.UserData = state;
  ti92GraphModeChanged(state.controls.modeGraphMode, []);
  state = fig.UserData;
  assert_isequal(state.graphMode, modes{k});
  ti92KeyPressed(state.controls.input, [], 'GRAPH');
  state = fig.UserData;
  assert_isequal(state.controls.tabs.SelectedTab, pages{k});
end

state.controls.modeGraphMode.Value = 'Differential Eq.';
fig.UserData = state;
ti92GraphModeChanged(state.controls.modeGraphMode, []);
state = fig.UserData;
assert_isequal(state.controls.advancedGraphMode.Value, 'ODE');
assert_isequal(char(state.controls.advancedOdeMethod.Visible), 'on');

session = ti92CaptureSession(state);
assert_isequal(session.settings.graphMode, 'Differential Eq.');
legacySession = session;
legacySession.settings = rmfield(legacySession.settings, 'graphMode');
state = ti92ApplySession(state, legacySession);
assert_isequal(state.graphMode, 'Function');
assert_isequal(state.controls.modeGraphMode.Value, 'Function');
close(fig);
%=============================================================================
