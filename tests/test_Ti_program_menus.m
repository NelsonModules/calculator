% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
calculator.Menu('reset');
calculator.Menu('queue', 2);
source = ['Toolbar', newline, 'Title "Choose"', newline, ...
'Item "First",one', newline, 'Item "Second",two', newline, ...
'EndTBar', newline, 'Lbl one', newline, '1 -> selected', newline, ...
'Goto done', newline, 'Lbl two', newline, '2 -> selected', newline, ...
'Lbl done', newline, 'Disp selected'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'selected'), 2);
assert_istrue(contains(text, '2'));
assert_istrue(contains(translated, 'programTransfer'));
%=============================================================================
source = ['Custom', newline, 'Title "Math"', newline, ...
'Item "sin("', newline, 'Item "cos("', newline, ...
'Title "Tools"', newline, 'Item "ClrHome"', newline, ...
'EndCustm', newline, 'CustmOn'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
definitions = calculator.Menu('definitions');
assert_isequal(definitions(1).title, 'Math');
assert_isequal(definitions(1).items, {'sin(', 'cos('});
assert_isequal(definitions(2).title, 'Tools');
assert_istrue(calculator.Menu('enabled'));
[ok, text] = ti92ExecuteProgram('CustmOff', 'TI-BASIC');
assert_istrue(ok, text);
assert_isfalse(calculator.Menu('enabled'));
%=============================================================================
source = ['InputStr "Integer",s', newline, ...
'expr(s) * 2 -> converted', newline, ...
'Text "Answer "&string(converted)'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC', 's="21"');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'converted'), 42);
assert_istrue(contains(text, 'Answer 42'));
%=============================================================================
[ok, text] = ti92ExecuteProgram( ...
['Toolbar', newline, 'Title "A"', newline, 'Item "One"', newline, ...
'EndTBar'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'requires text and a label'));
[ok, text] = ti92ExecuteProgram( ...
['Custom', newline, 'Title "A"', newline, 'Item "One",target', newline, ...
'EndCustm'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'without a label'));
%=============================================================================
calculator.Menu('reset');
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.programInput.Value = {'Custom'; 'Title "Math"'; ...
'Item "sin("'; 'Item "cos("'; 'EndCustm'; 'CustmOn'};
fig.UserData = state;
ti92RunProgramCallback(state.controls.programInput, []);
state = fig.UserData;
assert_istrue(state.customMenuEnabled);
assert_isequal(state.customMenuDefinitions(1).title, 'Math');
assert_isequal(state.customMenuDefinitions(1).items, {'sin(', 'cos('});
assert_isequal(state.controls.functionKeys{1}.Text, 'F1');
assert_isequal(state.controls.customMenuLcdLabels{1}.Text, 'Math');
assert_isequal(char(state.controls.customMenuLcdLabels{1}.Visible), 'on');
assert_isequal(state.controls.customMenuToggle.Value, true);
assert_isequal(state.controls.customMenuStatus.Text, ...
'Custom F1-F8 menu active.');
close(fig);
%=============================================================================
evalin('base', 'clear(''selected'', ''converted'', ''s'')');
%=============================================================================
