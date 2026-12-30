%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
evalin('base', 'clear(''ti92_history_value'', ''ti92_history_after_error'')');
fig = Ti('Visible', 'off');
state = fig.UserData;

feval(state.controls.homeHistoryToTextButton.ButtonPushedFcn, ...
state.controls.homeHistoryToTextButton, []);
state = fig.UserData;
assert_istrue(endsWith(char(state.controls.status.Text), 'NO HISTORY'));

state.entryHistory = {'2 + 3', '7 -> ti92_history_value'};
state.entryIndex = 3;
fig.UserData = state;
feval(state.controls.homeHistoryToTextButton.ButtonPushedFcn, ...
state.controls.homeHistoryToTextButton, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.textTab);
assert_isequal(state.controls.textMode.Value, 'Home');
assert_isequal(state.controls.textName.Value, 'home_history');
assert_isequal(state.controls.textDocument.Value, state.entryHistory(:));
assert_istrue(contains(state.controls.textStatus.Text, '2 Home entries'));

state.controls.input.Value = 'pending input';
state.controls.textDocument.Value = {'% replay comment'; '2 + 3'; '';
'setMode("Angle","Degree")'; '7 -> ti92_history_value'};
fig.UserData = state;
feval(state.controls.textRunButton.ButtonPushedFcn, ...
state.controls.textRunButton, []);
state = fig.UserData;
assert_isequal(evalin('base', 'ti92_history_value'), 7);
assert_isequal(state.controls.input.Value, 'pending input');
assert_istrue(contains(state.controls.textStatus.Text, 'Executed 3 Home entries'));
assert_istrue(endsWith(char(state.controls.status.Text), 'TEXT'));
assert_isequal(state.angleMode, 'DEG');
assert_istrue(any(strcmp(state.entryHistory, '2 + 3')));

state.controls.textDocument.Value = {'1 + 1'; ...
'missing_function_for_home_script()'; '9 -> ti92_history_after_error'};
fig.UserData = state;
feval(state.controls.textRunButton.ButtonPushedFcn, ...
state.controls.textRunButton, []);
state = fig.UserData;
assert_isequal(evalin('base', 'exist(''ti92_history_after_error'', ''var'')'), 0);
assert_istrue(contains(state.controls.textStatus.Text, 'Stopped at line 2'));
assert_istrue(endsWith(char(state.controls.status.Text), 'ERROR'));
assert_isequal(state.controls.input.Value, 'pending input');

session = ti92CaptureSession(state);
assert_isequal(session.text.mode, 'Home');
state.controls.textMode.Value = 'Text';
state = ti92ApplySession(state, session);
assert_isequal(state.controls.textMode.Value, 'Home');
fig.UserData = state;
close(fig);
evalin('base', 'clear(''ti92_history_value'', ''ti92_history_after_error'')');
%=============================================================================
