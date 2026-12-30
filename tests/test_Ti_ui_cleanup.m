%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
ti92Plot2DCallback(state.controls.graphExpression, []);
state = fig.UserData;
viewer = state.controls.graphFigure;
renderer = state.controls.graphRenderFigure;
close(fig);
pause(0.5);
drawnow();
assert_isfalse(isgraphics(viewer));
assert_isfalse(isgraphics(renderer));
%=============================================================================
cleanupTimer = timer('ExecutionMode', 'singleShot', 'StartDelay', 10, ...
'TimerFcn', @(src, event) disp(''));
start(cleanupTimer);
ti92StopTimer(cleanupTimer);
ti92StopTimer(cleanupTimer);
%=============================================================================
