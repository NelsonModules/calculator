%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.input.Value = '2 + 3';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 5);
assert_isequal(numel(state.answerHistory), 1);

state.controls.input.Value = '10 + 2';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
state.controls.input.Value = 'ans(2) + entry(1)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 17);
assert_isequal(state.entryHistory{end}, 'ans(2) + entry(1)');

state.controls.input.Value = 'entry(3)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 5);
assert_isequal(numel(state.answerHistory), 4);

state.controls.input.Value = 'ans(0)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(contains(state.controls.status.Text, 'ERROR'));
assert_istrue(contains(state.history{end}, '1 through 99'));
assert_isequal(state.lastAnswer, 5);
state.controls.input.Value = 'entry(1 + 1)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(contains(state.history{end}, 'literal integer index'));

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(numel(session.home.answerHistory), 4);
state = ti92ClearHomeState(state);
assert_istrue(isempty(state.answerHistory));
assert_istrue(isempty(state.entryHistory));
state = ti92ApplySession(state, session);
fig.UserData = state;
state.controls.input.Value = 'ans(1)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 5);

state.controls.input.Value = 'pending input';
fig.UserData = state;
feval(state.controls.homeClearButton.ButtonPushedFcn, ...
state.controls.homeClearButton, []);
state = fig.UserData;
assert_isequal(state.controls.input.Value, 'pending input');
assert_istrue(isempty(state.answerHistory));
assert_istrue(isempty(state.entryHistory));

state.controls.input.Value = '4 + 5';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
state.controls.input.Value = 'ClrHome';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(isempty(state.answerHistory));
assert_isequal(state.entryHistory, {'ClrHome'});
assert_isequal(numel(state.history), 2);

assignin('base', 'ti92__programFigure', fig);
[ok, unused, translated] = ti92ExecuteProgram( ...
['ClrHome', newline, 'Disp 7'], 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(translated, 'calculator.System'));
assert_istrue(contains(lower(translated), 'clrhome'));
state = fig.UserData;
assert_istrue(isempty(state.answerHistory));
assert_istrue(isempty(state.entryHistory));
evalin('base', 'clear(''ti92__programFigure'')');

state.resultMode = 'EXACT';
state.controls.input.Value = '1 / 3';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
state.controls.input.Value = 'ans() + 1 / 3';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, '2/3');
state.resultMode = 'AUTO';
state.controls.input.Value = '''hello''';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
state.controls.input.Value = 'ans()';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.lastAnswer, 'hello');

assert_checkerror('calculator.History(''answer'', 0)', ...
'History index must be an integer from 1 through 99.');
assert_checkerror('calculator.History(''entry'', 100)', ...
'History index must be an integer from 1 through 99.');
close(fig);
%=============================================================================
