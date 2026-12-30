%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

definitions = ti92DefaultCustomMenu();
assert_isequal(numel(definitions), 8);
assert_isequal(definitions(3).title, 'Solve');
data = ti92CustomMenuData(definitions);
assert_isequal(size(data), [8 3]);
assert_istrue(contains(data{1, 3}, 'x'));
assert_isequal(ti92ParseCustomMenuData(data), definitions);
invalid = data;
invalid{1, 2} = 'Too long title';
assert_checkerror('ti92ParseCustomMenuData(invalid)', ...
'Custom menu titles must contain 1 to 7 characters.');

fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isfalse(state.customMenuEnabled);
assert_isequal(state.controls.functionKeys{3}.Text, 'F3');
assert_istrue(~isempty(findall(fig, 'Text', 'Custom Menu')));

state.controls.customMenuToggle.Value = true;
fig.UserData = state;
ti92CustomMenuEnabledChanged(state.controls.customMenuToggle, []);
state = fig.UserData;
assert_istrue(state.customMenuEnabled);
assert_isequal(state.controls.functionKeys{1}.Text, 'F1');
assert_isequal(state.controls.customMenuLcdLabels{1}.Text, 'Vars');
assert_isequal(state.controls.customMenuLcdLabels{3}.Text, 'Solve');
assert_isequal(char(state.controls.customMenuLcdLabels{1}.Visible), 'on');

state.controls.input.Value = '';
fig.UserData = state;
feval(fig.WindowKeyPressFcn, fig, struct('Key', 'F1', 'Character', ''));
state = fig.UserData;
assert_isequal(char(state.controls.customMenuPopup.Visible), 'on');
assert_isequal(state.controls.customMenuItems.Items, definitions(1).items);
state.controls.customMenuItems.Value = 'b';
fig.UserData = state;
ti92InsertCustomMenuItem(state.controls.customMenuInsert, []);
state = fig.UserData;
assert_isequal(state.controls.input.Value, 'b');
assert_isequal(char(state.controls.customMenuPopup.Visible), 'off');

data = state.controls.customMenuTable.Data;
data{1, 2} = 'Trig';
data{1, 3} = 'sin(;cos(';
state.controls.customMenuTable.Data = data;
fig.UserData = state;
ti92ApplyCustomMenuCallback(state.controls.customMenuApply, []);
state = fig.UserData;
assert_isequal(state.customMenuDefinitions(1).title, 'Trig');
assert_isequal(state.customMenuDefinitions(1).items, {'sin(', 'cos('});
assert_isequal(state.controls.customMenuLcdLabels{1}.Text, 'Trig');

state.controls.input.Value = 'CustmOff';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isfalse(state.customMenuEnabled);
assert_isequal(state.controls.functionKeys{1}.Text, 'F1');
assert_isequal(char(state.controls.customMenuLcdLabels{1}.Visible), 'off');
state.controls.input.Value = 'CustmOn';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(state.customMenuEnabled);
assert_isequal(state.controls.customMenuLcdLabels{1}.Text, 'Trig');

state.history = {'old input'; 'old result'};
state.controls.input.Value = 'ClrHome';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(numel(state.history), 2);
assert_istrue(contains(state.history{end}, 'Home cleared'));

assignin('base', 'x', 1);
assignin('base', 'y', 2);
assignin('base', 'z', 3);
assignin('base', 'longName', 4);
state = ti92RefreshVariableControls(state, '', '');
xIndex = find(strcmp({state.varLinkEntries.name}, 'x'), 1);
zIndex = find(strcmp({state.varLinkEntries.name}, 'z'), 1);
state.varLinkEntries(xIndex).locked = true;
state.varLinkEntries(zIndex).archived = true;
state.controls.graphFunctionTable.Data{1, 1} = true;
state.tableData = [1 2];
state.controls.tableOutput.Data = state.tableData;
state.controls.input.Value = 'NewProb';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(evalin('base', 'exist(''x'', ''var'')'), 1);
assert_isequal(evalin('base', 'exist(''y'', ''var'')'), 0);
assert_isequal(evalin('base', 'exist(''z'', ''var'')'), 1);
assert_isequal(evalin('base', 'longName'), 4);
assert_isfalse(state.controls.graphFunctionTable.Data{1, 1});
assert_istrue(isempty(state.tableData));
assert_istrue(contains(state.history{end}, 'New problem'));

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_istrue(session.customMenu.enabled);
assert_isequal(session.customMenu.definitions(1).title, 'Trig');
state.customMenuEnabled = false;
state.customMenuDefinitions = ti92DefaultCustomMenu();
state = ti92ApplySession(state, session);
assert_istrue(state.customMenuEnabled);
assert_isequal(state.controls.customMenuLcdLabels{1}.Text, 'Trig');
legacy = rmfield(session, 'customMenu');
state = ti92ApplySession(state, legacy);
assert_isfalse(state.customMenuEnabled);
assert_isequal(state.controls.functionKeys{1}.Text, 'F1');

state.controls.input.Value = '';
fig.UserData = state;
feval(fig.WindowKeyPressFcn, fig, struct('Key', 'F3', 'Character', ''));
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.graphTab);
close(fig);
evalin('base', 'clear(''x'', ''z'', ''longName'')');
%=============================================================================
