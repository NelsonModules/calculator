%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isequal(state.lcdMode, 'home');
assert_isapprox(state.controls.history.Position, ...
  [10 42 478 120] .* state.layout.WindowScale, 1e-9);
for k = 1:numel(state.controls.lcdApplicationControls)
  assert_isequal(char(state.controls.lcdApplicationControls{k}.Visible), 'off');
end

ti92KeyPressed(state.controls.input, [], 'APPS');
state = fig.UserData;
assert_isequal(state.lcdMode, 'apps');
assert_isapprox(state.controls.history.Position, ...
  [10 42 478 22] .* state.layout.WindowScale, 1e-9);
for k = 1:numel(state.controls.lcdApplicationControls)
  assert_isequal(char(state.controls.lcdApplicationControls{k}.Visible), 'on');
end

ti92KeyPressed(state.controls.input, [], 'VARS');
state = fig.UserData;
assert_isequal(state.lcdMode, 'home');
assert_isequal(state.controls.tabs.SelectedTab, state.controls.variablesTab);
for k = 1:numel(state.controls.lcdApplicationControls)
  assert_isequal(char(state.controls.lcdApplicationControls{k}.Visible), 'off');
end

state.history = {'one', 'two', 'three', 'four', 'five', 'six', 'seven'};
state = ti92SetLcdMode(state, 'home');
assert_isfalse(contains(state.controls.history.Text, 'one'));
assert_istrue(contains(state.controls.history.Text, 'two'));
assert_istrue(contains(state.controls.history.Text, sprintf('\n')));
fig.UserData = state;
close(fig);

text = ti92LcdHistoryText({repmat('x', 1, 80)});
assert_isequal(length(text), 66);
assert_istrue(endsWith(text, '...'));
%=============================================================================
