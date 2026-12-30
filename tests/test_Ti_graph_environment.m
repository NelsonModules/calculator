% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, text, value] = ti92GraphEnvironmentCommand(state, 'xmin');
assert_istrue(handled && ok);
assert_isequal(value, -10);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, '-12 -> xmin');
assert_istrue(ok);
assert_isequal(state.controls.xMin.Value, -12);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, 'xmax = xmin + 24');
assert_istrue(ok);
assert_isequal(state.controls.xMax.Value, 12);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, '0.1 -> dx');
assert_istrue(ok);
assert_isapprox(state.controls.xMax.Value, 11.8, 1e-12);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, 'deltax');
assert_istrue(ok);
assert_isapprox(value, 0.1, 1e-12);
[unused, state, ok, text, unused] = ...
ti92GraphEnvironmentCommand(state, '-1 -> yscl');
assert_istrue(~ok);
assert_istrue(contains(text, 'positive'));

state.controls.advancedGraphMode.Value = 'Parametric';
[unused, state, ok, unused, unused] = ...
ti92GraphEnvironmentCommand(state, '-2 -> tmin');
assert_istrue(ok);
assert_isequal(state.controls.advancedStart.Value, -2);
[unused, state, ok, unused, unused] = ...
ti92GraphEnvironmentCommand(state, '25 -> nmax');
assert_istrue(ok);
assert_isequal(state.controls.sequenceLast.Value, 25);

[unused, state, ok, text, value] = ...
ti92GraphEnvironmentCommand(state, 'setGraph("Grid","Off")');
assert_istrue(ok);
assert_isequal(value, 'On');
assert_isequal(text, '"On"');
assert_isequal(state.controls.graphGrid.Value, false);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, 'setGraph("Axes","Off")');
assert_istrue(ok);
assert_isequal(value, 'On');
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, 'setGraph("Coordinates","Polar")');
assert_istrue(ok);
assert_isequal(value, 'Rect');
assert_isequal(state.graphEnvironment.coordinateMode, 'Polar');
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, 'setGraph("Style","Wire Frame")');
assert_istrue(ok);
assert_isequal(value, 'Hidden Surface');
assert_isequal(state.graphEnvironment.surfaceStyle, 'Wire Frame');

state.controls.graphAxesVisible.Value = true;
state.controls.graphGrid.Value = true;
state.controls.graphExpression.Value = 'sin(x)';
state.graphQuickSnapshot = '';
state.graphEnvironment.xscl = 2;
state.graphEnvironment.yscl = 0.5;
fig.UserData = state;
ti92Plot2DCallback(state.controls.graphFunctionTable, []);
state = fig.UserData;
assert_isequal(diff(state.controls.graphAxes.XTick), ...
2 * ones(1, numel(state.controls.graphAxes.XTick) - 1));
state = ti92GraphTraceStep(state, 'current');
assert_istrue(contains(state.controls.graphTraceLabel.String, 'r='));

fig.UserData = state;
ti92Plot3DCallback(state.controls.surfaceExpression, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.surfaceAxes));
assert_istrue(numel(state.controls.surfaceAxes.Children) >= 1);

session = ti92CaptureSession(state);
assert_isequal(session.graph.environment.xscl, 2);
state.graphEnvironment = ti92DefaultGraphEnvironment();
state = ti92RestoreGraphSession(state, session.graph);
assert_isequal(state.graphEnvironment.xscl, 2);
database = ti92CaptureGraphDatabase(state);
assert_isequal(database.graph.environment.coordinateMode, 'Polar');
state.controls.input.Value = '-9 -> xmin';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.controls.xMin.Value, -9);
assert_istrue(contains(state.history{end}, '-9'));
close(fig);
%=============================================================================
