%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isequal(state.displayContrast, 6);
assert_isequal(state.controls.toolsDisplayContrast.Value, 6);
assert_isequal(state.controls.toolsDisplayContrastValue.Text, '6 / 10');
defaultBackground = state.controls.history.BackgroundColor;
defaultInk = state.controls.history.FontColor;

state = ti92ApplyDisplayContrast(state, 20);
assert_isequal(state.displayContrast, 10);
assert_isequal(state.controls.toolsDisplayContrast.Value, 10);
assert_istrue(sum(state.controls.history.BackgroundColor) < sum(defaultBackground));
assert_istrue(sum(state.controls.history.FontColor) < sum(defaultInk));
fig.UserData = state;

ti92KeyPressed(state.controls.input, [], 'DIAM');
state = fig.UserData;
assert_istrue(state.diamondMode);
ti92KeyPressed(state.controls.input, [], '<');
state = fig.UserData;
assert_isequal(state.displayContrast, 9);
assert_isfalse(state.diamondMode);
assert_istrue(contains(state.controls.status.Text, '9 / 10'));

ti92KeyPressed(state.controls.input, [], 'DIAM');
ti92PhysicalKeyPressed(fig, struct('Key', 'rightarrow'));
state = fig.UserData;
assert_isequal(state.displayContrast, 10);
assert_isfalse(state.diamondMode);

state.controls.toolsDisplayContrast.Value = 3.4;
fig.UserData = state;
ti92DisplayContrastChanged(state.controls.toolsDisplayContrast, []);
state = fig.UserData;
assert_isequal(state.displayContrast, 3);
assert_isequal(state.controls.toolsDisplayContrast.Value, 3);
assert_isequal(state.controls.toolsDisplayContrastValue.Text, '3 / 10');

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.settings.displayContrast, 3);
legacySession = session;
legacySession.settings = rmfield(legacySession.settings, 'displayContrast');
state = ti92ApplySession(state, legacySession);
assert_isequal(state.displayContrast, 6);
assert_isequal(state.controls.toolsDisplayContrast.Value, 6);
fig.UserData = state;
close(fig);
%=============================================================================
