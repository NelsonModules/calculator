% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[command, arguments] = ti92ParseGraphDrawingCommand('PxlOn(25,50)');
assert_isequal(command, 'pxlon');
assert_isequal(arguments, {'25', '50'});
[command, arguments] = ti92ParseGraphDrawingCommand('DrawParm t*cos(t),t*sin(t),0,10,.1');
assert_isequal(command, 'drawparm');
assert_isequal(numel(arguments), 5);
[command, arguments] = ti92ParseGraphDrawingCommand('PixelHorizontal 25,-1');
assert_isequal(command, 'pxlhorz');
assert_isequal(arguments{2}, '-1');
[command, arguments] = ti92ParseGraphDrawingCommand('notALine(1)');
assert_istrue(isempty(command));

fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, text, value] = ...
ti92GraphDrawingCommand(state, 'PxlOn 25,50');
assert_istrue(handled && ok);
assert_isequal(text, 'Done');
assert_isequal(state.graphDrawObjects(1).type, 'Pixel');
assert_isequal(ti92GraphPixelState(state.graphDrawObjects, [25 50]), true);
[handled, state, ok, text, value] = ...
ti92GraphDrawingCommand(state, 'pxlTest(25,50)');
assert_istrue(ok && value);
assert_isequal(text, 'true');
[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PxlChg 25,50');
assert_istrue(ok);
assert_isequal(ti92GraphPixelState(state.graphDrawObjects, [25 50]), false);
[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PxlOff 25,50');
assert_istrue(ok);
assert_isequal(state.graphDrawObjects(end).mode, 0);

[unused, state, ok, unused, unused] = ...
ti92GraphDrawingCommand(state, 'PtOn 0,0');
assert_istrue(ok);
assert_isequal(eval(state.graphDrawObjects(end).primary), [51 119]);
[unused, state, ok, unused, value] = ...
ti92GraphDrawingCommand(state, 'ptTest(0,0)');
assert_istrue(ok && value);

commands = {'Line -5,-2,5,2', 'LineHorz 2.5', 'LineVert -2.5', ...
  'Circle 1,2,3', 'LineTan cos(x),pi/4', 'DrawSlp 2,3,-2', ...
  'PxlLine 80,20,30,150,1', 'PxlHorz 25,1', 'PxlVert 50,1', ...
  'PxlCrcl 50,125,20,1', 'DrawFunc 1.25*x.*cos(x)', ...
  'DrawInv 1.25*x.*cos(x)', 'DrawParm t.*cos(t),t.*sin(t),0,10,.1', ...
  'DrawPol 5*cos(3*q),0,3.5,.1', 'Shade cos(x),sin(x),0,5,2,1', ...
  'PtText "origin",0,0', 'PxlText "sample",20,50'};
for k = 1:numel(commands)
  [handled, state, ok, text, value] = ...
  ti92GraphDrawingCommand(state, commands{k});
  assert_istrue(handled && ok);
end
types = {state.graphDrawObjects.type};
assert_istrue(any(strcmp(types, 'Tangent')));
assert_istrue(any(strcmp(types, 'Parametric')));
assert_istrue(any(strcmp(types, 'Polar')));
assert_istrue(any(strcmp(types, 'Shade')));
assert_istrue(any(strcmp(types, 'PixelCircle')));
assert_istrue(any(strcmp(types, 'PixelText')));

fig.UserData = state;
ti92Plot2DCallback(state.controls.graphDrawList, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.graphAxes));
assert_istrue(contains(state.controls.graphPreview.Value, 'drawing(s) plotted'));
assert_istrue(any(state.controls.graphImageControl.CData(:) == 0));

imageData = uint8(255 * ones(103, 239, 3));
pixelObjects = state.graphDrawObjects(startsWith(types, 'Pixel'));
rendered = ti92ApplyGraphPixelDrawings(imageData, pixelObjects);
assert_isequal(squeeze(rendered(26, 51, :)), uint8([0; 0; 0]));
assert_istrue(any(rendered(:) == 0));

[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'Graph x.^2');
assert_istrue(ok && contains(state.controls.graphExpression.Value, 'x.^2'));
[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'ClrGraph');
assert_istrue(ok && isempty(state.controls.graphExpression.Value));
[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'ClrDraw');
assert_istrue(ok && isempty(state.graphDrawObjects));
assert_isequal(state.controls.graphDrawList.Items, {'No drawings'});

[unused, state, ok, text, unused] = ...
ti92GraphDrawingCommand(state, 'PxlOn 103,0');
assert_istrue(~ok);
assert_istrue(contains(text, 'row 0..102'));
close(fig);

fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.input.Value = 'PxlOn 25,50';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(ti92GraphPixelState(state.graphDrawObjects, [25 50]), true);
assert_istrue(isgraphics(state.controls.graphAxes));
assert_istrue(contains(state.history{end}, 'Done'));
close(fig);
%=============================================================================
