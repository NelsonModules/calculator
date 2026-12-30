%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

fig = Ti('Visible', 'off');
state = fig.UserData;
assert_istrue(any(strcmp(ti92ApplicationNames(), 'Two Graph')));
assert_isequal(state.twoGraphActive, 1);
assert_isequal(size(state.controls.twoGraphCanvas1.Icon), [120 288 3]);

ti92KeyPressed(state.controls.input, [], 'TWOGRAPH');
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.twoGraphTab);
assert_istrue(contains(state.controls.status.Text, '2GRAPH'));

state.controls.twoGraphExpression1.Value = 'sin(x)';
state.controls.twoGraphXMin1.Value = -6;
state.controls.twoGraphXMax1.Value = 6;
state.controls.twoGraphYMin1.Value = -2;
state.controls.twoGraphYMax1.Value = 2;
fig.UserData = state;
ti92TwoGraphCallback(state.controls.twoGraphCanvas1, [], 'plot1');
state = fig.UserData;
image1 = state.controls.twoGraphCanvas1.Icon;
assert_isequal(size(image1), [120 288 3]);
assert_istrue(numel(unique(image1(:))) > 8);

state.controls.twoGraphExpression2.Value = 'x^2 / 8 - 2';
fig.UserData = state;
ti92TwoGraphCallback(state.controls.twoGraphCanvas2, [], 'plot2');
state = fig.UserData;
assert_isequal(state.twoGraphActive, 2);
assert_istrue(numel(unique(state.controls.twoGraphCanvas2.Icon(:))) > 8);

ti92TwoGraphCallback(state.controls.twoGraphCanvas1, [], 'copy12');
state = fig.UserData;
assert_isequal(state.controls.twoGraphExpression2.Value, 'sin(x)');
assert_isequal(state.controls.twoGraphXMin2.Value, -6);
assert_isequal(state.twoGraphActive, 2);

state.controls.twoGraphExpression1.Value = 'x';
state.controls.twoGraphExpression2.Value = 'x^3';
fig.UserData = state;
ti92TwoGraphCallback(state.controls.twoGraphCanvas1, [], 'swap');
state = fig.UserData;
assert_isequal(state.controls.twoGraphExpression1.Value, 'x^3');
assert_isequal(state.controls.twoGraphExpression2.Value, 'x');
assert_isequal(state.twoGraphActive, 1);

state.controls.graphExpression.Value = 'exp(-x^2)';
fig.UserData = state;
ti92TwoGraphCallback(state.controls.twoGraphCanvas1, [], 'fromy');
state = fig.UserData;
assert_isequal(state.controls.twoGraphExpression1.Value, 'exp(-x^2)');
state.controls.twoGraphExpression1.Value = 'cos(x)';
fig.UserData = state;
ti92TwoGraphCallback(state.controls.twoGraphCanvas1, [], 'toy');
state = fig.UserData;
assert_isequal(state.controls.graphExpression.Value, 'cos(x)');

state.controls.twoGraphExpression2.Value = 'sqrt(abs(x))';
state.controls.twoGraphXMin2.Value = -4;
state.controls.twoGraphXMax2.Value = 5;
state.controls.twoGraphYMin2.Value = -1;
state.controls.twoGraphYMax2.Value = 3;
fig.UserData = state;
session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.twoGraph.expression2, 'sqrt(abs(x))');
assert_isequal(session.twoGraph.bounds2, [-4 5 -1 3]);

state.controls.twoGraphExpression2.Value = '0';
state = ti92ApplySession(state, session);
assert_isequal(state.controls.twoGraphExpression2.Value, 'sqrt(abs(x))');
assert_isequal(state.controls.twoGraphXMax2.Value, 5);
legacy = rmfield(session, 'twoGraph');
state.controls.twoGraphExpression1.Value = 'legacy';
state = ti92ApplySession(state, legacy);
assert_isequal(state.controls.twoGraphExpression1.Value, 'legacy');
close(fig);
%=============================================================================
