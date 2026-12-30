%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text] = ti92EvaluateExpression('Exec "00"');
assert_isfalse(ok);
assert_istrue(contains(text, 'not implemented'));
[ok, text] = ti92EvaluateExpression('FlashApps');
assert_isfalse(ok);
assert_istrue(contains(text, 'not implemented'));
[ok, text] = ti92EvaluateExpression('6_m');
assert_isfalse(ok);
assert_istrue(contains(text, 'Inline unit expressions are not implemented'));
assert_isequal(ti92BasicExpression('ti92_angle_x'), 'ti92_angle_x');
[ok, text, value] = ti92EvaluateExpression('"Exec 6_m"');
assert_istrue(ok, text);
assert_isequal(char(value), 'Exec 6_m');
%=============================================================================
[ok, text] = ti92ExecuteProgram(['Prgm', newline, ...
'Exec "00"', newline, 'EndPrgm'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'not implemented'));
%=============================================================================
fig = Ti('Visible', 'off');
assert_istrue(isgraphics(fig));
state = fig.UserData;
state.controls.input.Value = 'Exec "00"';
fig.UserData = state;
evaluate = findall(state.controls.homeTab, 'Text', 'Evaluate');
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_istrue(isgraphics(fig));
assert_istrue(contains(state.controls.status.Text, 'ERROR'));
assert_istrue(any(contains(state.history, 'not implemented')));
%=============================================================================
failureButton = uibutton(state.controls.homeTab, 'Text', 'Failure probe', ...
'Visible', 'off', 'ButtonPushedFcn', @(src, event) ...
error('calculator:Ti:testFailure', 'Controlled callback failure.'));
wrappedCount = ti92InstallSafeCallbacks(fig);
assert_istrue(wrappedCount >= 1);
caught = false;
try
  feval(failureButton.ButtonPushedFcn, failureButton, []);
catch
  caught = true;
end
assert_isfalse(caught);
assert_istrue(isgraphics(fig));
state = fig.UserData;
assert_istrue(any(contains(state.history, 'Controlled callback failure.')));
delete(failureButton);
failureTimer = timer('ExecutionMode', 'singleShot', 'StartDelay', 10);
ti92SafeTimerCallback(failureTimer, [], @(timerObject, event, mainFigure) ...
error('calculator:Ti:testTimerFailure', 'Controlled timer failure.'), fig);
assert_istrue(isgraphics(fig));
state = fig.UserData;
assert_istrue(any(contains(state.history, 'Controlled timer failure.')));
delete(failureTimer);
close(fig);
assert_isfalse(isgraphics(fig));
%=============================================================================
