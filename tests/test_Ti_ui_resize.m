%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
screen = get(0, 'ScreenSize');
fig = Ti('Visible', 'off');
inputPosition = fig.UserData.controls.input.Position;
fig.Position = [80 60 840 560];
tic();
feval(fig.SizeChangedFcn, fig, []);
resizeCallbackTime = toc();
assert_istrue(resizeCallbackTime < 0.5);
pause(0.08);
drawnow();
tic();
for k = 1:40
  feval(fig.SizeChangedFcn, fig, []);
end
resizeBurstTime = toc();
assert_istrue(resizeBurstTime < 0.5);
pause(0.08);
drawnow();
state = fig.UserData;
assert_isequal(fig.Position(3:4), [840 560]);
renderFactor = state.layout.RenderScaleFactor;
assert_isapprox(state.controls.root.Position, [0 0 840 560] .* renderFactor, 1e-9);
assert_isequal(char(state.controls.root.Visible), 'on');
assert_istrue(all(state.controls.input.Position(3:4) <= inputPosition(3:4)));
assert_isapprox(state.controls.input.Position, [8 8 382.4 24], 1e-9);
assert_istrue(isempty(state.layout.ResizeTimer));
assert_isfalse(state.layout.ResizeBusy);
close(fig);
%=============================================================================
fig = Ti('Visible', 'off');
fig.Position = [80 60 840 700];
feval(fig.SizeChangedFcn, fig, []);
pause(0.08);
drawnow();
assert_isequal(fig.Position(3:4), [840 560]);
renderFactor = fig.UserData.layout.RenderScaleFactor;
assert_isapprox(fig.UserData.controls.root.Position, ...
  [0 0 840 560] .* renderFactor, 1e-9);
pause(0.1);
drawnow();
close(fig);
%=============================================================================
fig = Ti('Visible', 'off', 'Position', [20 20 100 100]);
assert_istrue(fig.Position(3) >= 0.4 * 1050 - 1);
assert_isapprox(fig.Position(3) / fig.Position(4), 1.5, 0.01);
close(fig);
%=============================================================================
fig = Ti('Visible', 'on');
drawnow();
assert_istrue(isgraphics(fig));
assert_isequal(fig.WindowState, 'normal');
assert_istrue(all(fig.Position(1:2) > -30000));
assert_istrue(isa(fig.SizeChangedFcn, 'function_handle'));
fig.WindowState = 'maximized';
pause(0.3);
drawnow();
assert_isequal(fig.WindowState, 'normal');
assert_istrue(fig.Position(3) <= 1050);
assert_istrue(fig.Position(4) <= 700);
assert_istrue(isvalid(fig.UserData.layout.WindowStateTimer));
close(fig);
%=============================================================================
fig = Ti('Visible', 'off', 'Position', [1 1 10000 8000]);
assert_istrue(fig.Position(3) <= screen(3));
assert_istrue(fig.Position(4) <= screen(4));
assert_istrue(fig.Position(3) <= 1050);
assert_istrue(fig.Position(4) <= 700);
assert_isapprox(fig.Position(3) / fig.Position(4), 1.5, 0.01);
state = fig.UserData;
assert_istrue(state.controls.input.Position(3) <= ...
  fig.Position(3) * state.layout.RenderScaleFactor);
close(fig);
%=============================================================================
fig = Ti('Visible', 'off');
fig.Position = [40 40 1400 900];
feval(fig.SizeChangedFcn, fig, []);
expectedPosition = ti92FitPositionToScreen([40 40 1400 900], [1050 700]);
assert_isequal(fig.Position(3:4), expectedPosition(3:4));
close(fig);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
ti92Plot2DCallback(state.controls.graphExpression, []);
state = fig.UserData;
viewer = state.controls.graphFigure;
viewer.Position = [40 40 900 620];
feval(viewer.SizeChangedFcn, viewer, []);
state = fig.UserData;
assert_isequal(state.controls.graphImageControl.Position, [10 80 880 530]);
resizeTimer = viewer.UserData.ResizeTimer;
feval(viewer.SizeChangedFcn, viewer, []);
assert_isequal(viewer.UserData.ResizeTimer, resizeTimer);
pause(0.15);
drawnow();
state = fig.UserData;
assert_isequal(state.controls.graphRenderFigure.Position(3:4), [880 530]);
renderFile = state.graphRenderFile;
assert_isfalse(isfile(renderFile));
close(viewer);
pause(0.5);
drawnow();
state = fig.UserData;
assert_istrue(isempty(state.controls.graphFigure));
assert_istrue(isempty(state.controls.graphRenderFigure));
assert_isfalse(isfile(renderFile));
close(fig);
%=============================================================================
