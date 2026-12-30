%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
evalin('base', 'clear(''ti92_link_a'', ''ti92_link_b'', ''ti92_link_m'', ''ti92_link_t'')');
assignin('base', 'ti92_link_a', 42);
assignin('base', 'ti92_link_m', magic(3));
assignin('base', 'ti92_link_t', 'hello');

info = ti92WorkspaceVariableInfo();
names = {info.name};
scalarInfo = info(strcmp(names, 'ti92_link_a'));
matrixInfo = info(strcmp(names, 'ti92_link_m'));
textInfo = info(strcmp(names, 'ti92_link_t'));
assert_isequal(ti92VariableType(scalarInfo), 'Numeric');
assert_isequal(ti92VariableType(matrixInfo), 'Matrix');
assert_isequal(ti92VariableType(textInfo), 'Text');
assert_isequal(ti92VariableSizeText(matrixInfo.size), '3x3');

fig = Ti('Visible', 'off');
state = fig.UserData;
state = ti92RefreshVariableControls(state, 'ti92_link_a', '');
fig.UserData = state;
assert_istrue(any(strcmp(state.variableViewNames, 'ti92_link_a')));
assert_istrue(contains(char(state.controls.variableInfo.Value{1}), 'Numeric'));

state.controls.variableName.Value = 'ti92_link_b';
fig.UserData = state;
ti92CopyVariableCallback(state.controls.variableName, []);
state = fig.UserData;
assert_isequal(evalin('base', 'ti92_link_b'), 42);
assert_istrue(any(strcmp(state.variableViewNames, 'ti92_link_b')));

state = localSelectVariable(state, 'ti92_link_b');
fig.UserData = state;
ti92ToggleVariableLockCallback(state.controls.variableList, []);
state = fig.UserData;
state.controls.input.Value = '99 -> ti92_link_b';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(evalin('base', 'ti92_link_b'), 42);
assert_istrue(contains(char(state.history{end}), 'locked'));
ti92ClearVariableCallback(state.controls.variableList, []);
state = fig.UserData;
assert_isequal(evalin('base', 'exist(''ti92_link_b'', ''var'')'), 1);
assert_istrue(contains(char(state.controls.variableInfo.Value{1}), 'Locked'));

ti92ToggleVariableLockCallback(state.controls.variableList, []);
state = fig.UserData;
ti92ToggleVariableArchiveCallback(state.controls.variableList, []);
state = fig.UserData;
ti92ClearVariableCallback(state.controls.variableList, []);
state = fig.UserData;
assert_isequal(evalin('base', 'exist(''ti92_link_b'', ''var'')'), 1);
assert_istrue(contains(char(state.controls.variableInfo.Value{1}), 'Unarchive'));

ti92ToggleVariableArchiveCallback(state.controls.variableList, []);
state = fig.UserData;
state.controls.variableFolderName.Value = 'work';
fig.UserData = state;
ti92MoveVariableCallback(state.controls.variableFolderName, []);
state = fig.UserData;
index = find(strcmp({state.varLinkEntries.name}, 'ti92_link_b'), 1);
assert_isequal(state.varLinkEntries(index).folder, 'work');
assert_istrue(any(strcmp(state.varLinkFolders, 'work')));

state = localSelectVariable(state, 'ti92_link_b');
state.controls.variableName.Value = 'ti92_link_c';
fig.UserData = state;
ti92RenameVariableCallback(state.controls.variableName, []);
state = fig.UserData;
assert_isequal(evalin('base', 'exist(''ti92_link_b'', ''var'')'), 0);
assert_isequal(evalin('base', 'ti92_link_c'), 42);

state = localSelectVariable(state, 'ti92_link_c');
fig.UserData = state;
ti92ClearVariableCallback(state.controls.variableList, []);
assert_isequal(evalin('base', 'exist(''ti92_link_c'', ''var'')'), 0);

state = fig.UserData;
state.controls.variableTypeFilter.Value = 'Matrix';
state = ti92RefreshVariableControls(state, '', '');
assert_istrue(any(strcmp(state.variableViewNames, 'ti92_link_m')));
assert_isfalse(any(strcmp(state.variableViewNames, 'ti92_link_a')));

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_istrue(isfield(session, 'varLink'));
close(fig);
evalin('base', 'clear(''ti92_link_a'', ''ti92_link_m'', ''ti92_link_t'')');

function state = localSelectVariable(state, name)
  index = find(strcmp(state.variableViewNames, name), 1);
  state.controls.variableList.Value = state.controls.variableList.Items{index};
end
%=============================================================================
