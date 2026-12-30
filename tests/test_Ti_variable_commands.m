% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
evalin('base', ['clear(''ti92_cmd_a'', ''ti92_cmd_b'', ''ti92_cmd_c'', ', ...
'''ti92_cmd_list'', ''ti92_cmd_text'')']);
[command, arguments] = ti92ParseVariableCommand('MoveVar a,main,work');
assert_isequal(command, 'movevar');
assert_isequal(arguments, {'a', 'main', 'work'});
[command, unused] = ti92ParseVariableCommand('getFold()');
assert_isequal(command, 'getfold');
[command, unused] = ti92ParseVariableCommand('lockedValue + 1');
assert_istrue(isempty(command));

fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, text, value] = ti92VariableCommand(state, 'getFold()');
assert_istrue(handled && ok, text);
assert_isequal(value, 'main');
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'NewFold work');
assert_istrue(ok, text);
assert_isequal(state.currentFolder, 'work');
[unused, state, ok, text, value] = ...
ti92VariableCommand(state, 'setFold(main)');
assert_istrue(ok, text);
assert_isequal(value, 'work');
assert_isequal(state.currentFolder, 'main');
[unused, state, ok, text, value] = ...
ti92VariableCommand(state, 'setFold(work)');
assert_istrue(ok, text);
assert_isequal(value, 'main');
assert_isequal(state.currentFolder, 'work');
assert_istrue(contains(state.controls.variableTitle.Text, 'work'));

assignin('base', 'ti92_cmd_a', 42);
assignin('base', 'ti92_cmd_list', [1 2 3]);
assignin('base', 'ti92_cmd_text', 'hello');
[unused, state, ok, text, value] = ...
ti92VariableCommand(state, 'getType(ti92_cmd_a)');
assert_istrue(ok, text);
assert_isequal(value, 'EXPR');
[unused, state, ok, unused, value] = ...
ti92VariableCommand(state, 'getType(ti92_cmd_list)');
assert_istrue(ok);
assert_isequal(value, 'LIST');
[unused, state, ok, unused, value] = ...
ti92VariableCommand(state, 'getType(ti92_cmd_text)');
assert_istrue(ok);
assert_isequal(value, 'STR');
[unused, state, ok, text, value] = ...
ti92VariableCommand(state, 'getType(ti92_cmd_missing)');
assert_istrue(ok, text);
assert_isequal(value, 'NONE');

[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'CopyVar ti92_cmd_a,ti92_cmd_b');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_cmd_b'), 42);
index = find(strcmp({state.varLinkEntries.name}, 'ti92_cmd_b'), 1);
assert_isequal(state.varLinkEntries(index).folder, 'work');
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'Lock ti92_cmd_a,ti92_cmd_b');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'DelVar ti92_cmd_a');
assert_isfalse(ok);
assert_istrue(contains(lower(text), 'locked'));
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'Unlock ti92_cmd_a,ti92_cmd_b');
assert_istrue(ok, text);

[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'Archive ti92_cmd_a');
assert_istrue(ok, text);
index = find(strcmp({state.varLinkEntries.name}, 'ti92_cmd_a'), 1);
assert_istrue(state.varLinkEntries(index).archived);
assert_istrue(state.varLinkEntries(index).locked);
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'Unlock ti92_cmd_a');
assert_isfalse(ok);
assert_istrue(contains(text, 'unarchived'));
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'Unarchiv ti92_cmd_a');
assert_istrue(ok, text);
index = find(strcmp({state.varLinkEntries.name}, 'ti92_cmd_a'), 1);
assert_isfalse(state.varLinkEntries(index).archived);
assert_isfalse(state.varLinkEntries(index).locked);

[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'MoveVar ti92_cmd_a,work,data');
assert_istrue(ok, text);
index = find(strcmp({state.varLinkEntries.name}, 'ti92_cmd_a'), 1);
assert_isequal(state.varLinkEntries(index).folder, 'data');
assert_istrue(any(strcmp(state.varLinkFolders, 'data')));
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'Rename ti92_cmd_a,ti92_cmd_c');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_cmd_c'), 42);
index = find(strcmp({state.varLinkEntries.name}, 'ti92_cmd_c'), 1);
assert_isequal(state.varLinkEntries(index).folder, 'data');
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, ...
'DelVar ti92_cmd_c,ti92_cmd_b,ti92_cmd_list,ti92_cmd_text');
assert_istrue(ok, text);

[unused, state, ok, text, value] = ...
ti92VariableCommand(state, 'setFold(main)');
assert_istrue(ok, text);
assert_isequal(value, 'work');
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'DelFold data');
assert_istrue(ok, text);
assert_isfalse(any(strcmp(state.varLinkFolders, 'data')));
% 'work' must hold a variable: the test must not depend on its own workspace
assignin('base', 'ti92_cmd_keep', 1);
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'MoveVar ti92_cmd_keep,main,work');
assert_istrue(ok, text);
[unused, unused, ok, text, unused] = ...
ti92VariableCommand(state, 'DelFold work');
assert_isfalse(ok);
assert_istrue(contains(text, 'not empty'));
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'NewFold empty');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'setFold(main)');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'DelFold empty');
assert_istrue(ok, text);
assert_isfalse(any(strcmp(state.varLinkFolders, 'empty')));
[unused, unused, ok, text, unused] = ...
ti92VariableCommand(state, 'DelFold main');
assert_isfalse(ok);
assert_istrue(contains(text, 'main'));

[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'NewFold saved');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'setFold(saved)');
assert_istrue(ok, text);
assignin('base', 'ti92_folder_name', 'main');
[unused, state, ok, text, value] = ...
ti92VariableCommand(state, 'setFold(#ti92_folder_name)');
assert_istrue(ok, text);
assert_isequal(value, 'saved');
assert_isequal(state.currentFolder, 'main');
[unused, state, ok, text, unused] = ...
ti92VariableCommand(state, 'setFold(saved)');
assert_istrue(ok, text);
session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.varLink.currentFolder, 'saved');
state.currentFolder = 'main';
state = ti92ApplySession(state, session);
assert_isequal(state.currentFolder, 'saved');

state.controls.input.Value = 'getFold()';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 'saved');
assert_istrue(contains(state.history{end}, 'saved'));
close(fig);
evalin('base', 'clear(''ti92_folder_name'', ''ti92_cmd_keep'')');
%=============================================================================
