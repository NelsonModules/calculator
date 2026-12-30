% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isequal(char(calculator.Format(1.234567, 'f3')), '1.235');
assert_isequal(char(calculator.Format(1.234567, 's2')), '1.23E0');
assert_isequal(char(calculator.Format(1.234567, 'e3')), '1.235E0');
assert_isequal(char(calculator.Format(1234.567, 'g3')), '1,234.567');
assert_isequal(char(calculator.Format(1.234567, 'g3,r:')), '1:235');
assert_isequal(char(calculator.Format(0, 'e3')), '0.000E0');
%=============================================================================
[ok, text, translated] = ti92ExecuteProgram(...
['ClrIO', newline, 'Disp "A"', newline, 'Disp'], 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(strtrim(text), 'A');
assert_istrue(contains(translated, 'calculator.IO(''render'')'));

[ok, text] = ti92ExecuteProgram(...
'Disp format(1.234567,"s2")', 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(strtrim(text), '1.23E0');
%=============================================================================
source = ['Try', newline, 'missing_name + 1 -> value', newline, ...
'Else', newline, 'Errornum -> captured', newline, 'ClrErr', newline, ...
'EndTry', newline, 'Disp captured,errornum'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'captured'), 960);
assert_isequal(evalin('base', 'errornum'), 0);
assert_istrue(contains(translated, 'calculator.ErrorNumber'));

source = ['Try', newline, 'Try', newline, ...
'missing_again + 1 -> value', newline, 'Else', newline, 'PassErr', newline, ...
'EndTry', newline, 'Else', newline, 'errornum -> passed', newline, ...
'ClrErr', newline, 'EndTry'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'passed'), 960);
assert_isequal(evalin('base', 'errornum'), 0);

[ok, text] = ti92ExecuteProgram('unknown_value + 1', 'TI-BASIC');
assert_isfalse(ok);
assert_isequal(evalin('base', 'errornum'), 960);
%=============================================================================
fig = Ti('Visible', 'off');
assignin('base', 'ti92__programFigure', fig);
state = fig.UserData;

calculator.Display('g');
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.graphTab);
assert_isequal(char(state.controls.tabs.Visible), 'on');

calculator.Display('tbl');
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.tableTab);
assert_isequal(state.controls.tableTitle.Text, 'Function table');

calculator.Display('home');
state = fig.UserData;
assert_isequal(char(state.controls.tabs.Visible), 'off');
assert_isfalse(state.appOpen);

state.controls.programInput.Value = {'DispG'};
fig.UserData = state;
ti92RunProgramCallback(state.controls.programInput, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.graphTab);
assert_isequal(char(state.controls.tabs.Visible), 'on');

state.controls.programInput.Value = {'DispTbl'};
fig.UserData = state;
ti92RunProgramCallback(state.controls.programInput, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.tableTab);

state.controls.programInput.Value = {'DispHome'};
fig.UserData = state;
ti92RunProgramCallback(state.controls.programInput, []);
state = fig.UserData;
assert_isequal(char(state.controls.tabs.Visible), 'off');

evalin('base', ['clear(''ti92__programFigure'', ''captured'', ''passed'', ', ...
'''errornum'', ''value'')']);
close(fig);
%=============================================================================
