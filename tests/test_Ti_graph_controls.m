% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[command, arguments] = ti92ParseGraphControlCommand('FnOff 1,3');
assert_isequal(command, 'fnoff');
assert_isequal(arguments, {'1', '3'});
[command, arguments] = ti92ParseGraphControlCommand('Style(1,"thick")');
assert_isequal(command, 'style');
assert_isequal(numel(arguments), 2);
[command, arguments] = ti92ParseGraphControlCommand('Trace');
assert_isequal(command, 'trace');
[command, arguments] = ti92ParseGraphControlCommand('ZoomBox');
assert_isequal(command, 'zoombox');
assert_istrue(isempty(arguments));
[command, arguments] = ti92ParseGraphControlCommand('trace(A)');
assert_istrue(isempty(command));

fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, text, value] = ti92GraphControlCommand(state, 'FnOff 1');
assert_istrue(handled && ok);
assert_isequal(state.controls.graphFunctionTable.Data{1, 1}, false);
assert_istrue(~contains(state.controls.graphExpression.Value, 'sin(x)'));
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'FnOn 1');
assert_istrue(ok);
assert_isequal(state.controls.graphFunctionTable.Data{1, 1}, true);
[unused, state, ok, unused, unused] = ...
ti92GraphControlCommand(state, 'Style 1,"square"');
assert_istrue(ok);
assert_isequal(state.controls.graphFunctionTable.Data{1, 4}, 'Square');
[unused, state, ok, unused, unused] = ...
ti92GraphControlCommand(state, 'Style 2,"above"');
assert_istrue(ok);
assert_isequal(state.controls.graphFunctionTable.Data{2, 4}, 'Above');

original = [state.controls.xMin.Value state.controls.xMax.Value ...
state.controls.yMin.Value state.controls.yMax.Value];
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomSto');
assert_istrue(ok);
assert_isequal(state.graphZoomStored, original);
state.controls.xMin.Value = -3;
state.controls.xMax.Value = 7;
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomStd');
assert_istrue(ok);
assert_isequal([state.controls.xMin.Value state.controls.xMax.Value], [-10 10]);
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomPrev');
assert_istrue(ok);
assert_isequal([state.controls.xMin.Value state.controls.xMax.Value], [-3 7]);
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomRcl');
assert_istrue(ok);
assert_isequal([state.controls.xMin.Value state.controls.xMax.Value], original(1:2));
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomTrig');
assert_istrue(ok);
assert_isapprox(state.controls.xMin.Value, -2 * pi, 1e-12);
assert_isequal([state.controls.yMin.Value state.controls.yMax.Value], [-4 4]);
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomFit');
assert_istrue(ok);
assert_istrue(state.controls.yMin.Value < -0.9 && state.controls.yMax.Value > 0.9);
state.controls.dataTable.Data = [1 5; 2 7; 4 6];
[unused, state, ok, unused, unused] = ti92GraphControlCommand(state, 'ZoomData');
assert_istrue(ok);
assert_istrue(state.controls.xMin.Value < 1 && state.controls.xMax.Value > 4);

[unused, state, ok, unused, unused] = ...
ti92GraphControlCommand(state, 'DrwCtour [-2 0 2]');
assert_istrue(ok);
assert_isequal(state.controls.advancedGraphMode.Value, 'Contour');
assert_isequal(state.controls.advancedExpression2.Value, '[-2 0 2]');

state.controls.input.Value = 'Trace';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.graphAxes));
assert_istrue(contains(state.controls.graphTraceLabel.String, 'x='));
assert_isequal(state.controls.status.Text, ti92StatusText(state, 'TRACE'));
[unused, pending, ok, unused, unused] = ...
ti92GraphControlCommand(state, 'ZoomBox');
assert_istrue(ok);
assert_istrue(pending.graphCommandRefresh);
assert_isequal(pending.graphCommandAfterPlot, 'zoombox');
viewer = state.controls.graphFigure;
ti92GraphWindowCommand(viewer, 'box');
viewerState = viewer.UserData;
assert_istrue(viewerState.ZoomBoxActive);
ti92ZoomBoxGraphPoint(viewer, [-2 -1]);
assert_isequal(viewer.UserData.ZoomBoxFirst, [-2 -1]);
ti92ZoomBoxGraphPoint(viewer, [3 4]);
state = fig.UserData;
assert_isequal([state.controls.xMin.Value state.controls.xMax.Value], [-2 3]);
assert_isequal([state.controls.yMin.Value state.controls.yMax.Value], [-1 4]);
assert_isfalse(viewer.UserData.ZoomBoxActive);
ti92GraphWindowCommand(viewer, 'box');
assert_istrue(ti92CancelZoomBox(viewer));
assert_isfalse(viewer.UserData.ZoomBoxActive);

state.controls.input.Value = 'DrwCtour [-0.5 0 0.5]';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.controls.advancedGraphMode.Value, 'Contour');
assert_istrue(isgraphics(state.controls.graphAxes));
assert_istrue(contains(state.controls.advancedOutput.Text, 'Rendered Contour graph'));
state.graphZoomStored = [-7 7 -3 3];
session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.graph.zoomStored, [-7 7 -3 3]);
state.graphZoomStored = [];
state = ti92RestoreGraphSession(state, session.graph);
assert_isequal(state.graphZoomStored, [-7 7 -3 3]);
close(fig);
%=============================================================================
