%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[lineObject, lineLabel] = ti92CreateGraphDrawing( ...
'Line', '[-2 -1]', '[3 4]', 'Blue', 'Solid');
assert_isequal(lineObject.type, 'Line');
assert_istrue(contains(lineLabel, 'Line'));
[circleObject, unused] = ti92CreateGraphDrawing( ...
'Circle', '[1 2]', '3', 'Red', 'Dashed');
assert_isequal(circleObject.secondary, '3');
[textObject, unused] = ti92CreateGraphDrawing( ...
'Text', '[0 1]', 'turning point', 'Black', 'Solid');
assert_isequal(textObject.primary, '[0 1]');
[functionObject, unused] = ti92CreateGraphDrawing( ...
'Function', 'sin(2*x)', '[-3 3]', 'Green', 'Dotted');
assert_isequal(functionObject.style, 'Dotted');
[inverseObject, unused] = ti92CreateGraphDrawing( ...
'Inverse', 'x.^2', '[0 2]', 'Magenta', 'Dash-dot');
assert_isequal(inverseObject.type, 'Inverse');

assert_checkerror("ti92CreateGraphDrawing('Circle', '[0 0]', '-1', 'Red', 'Solid')", ...
'Radius must be a positive finite scalar.');
assert_checkerror("ti92CreateGraphDrawing('Line', '[0]', '[1 1]', 'Blue', 'Solid')", ...
'Point A must contain two finite values.');
assert_checkerror("ti92CreateGraphDrawing('Function', 'x', '[2 1]', 'Blue', 'Solid')", ...
'Range must contain two finite increasing values.');

objects = [lineObject circleObject textObject functionObject inverseObject];
items = ti92GraphDrawingObjectItems(objects);
assert_isequal(numel(items), 5);
assert_istrue(startsWith(items{5}, '5. Inverse'));
assert_isequal(ti92ValidateGraphDrawings(objects), objects);

fig = Ti('Visible', 'off');
state = fig.UserData;
assert_istrue(isempty(state.graphDrawObjects));
state.controls.graphDrawType.Value = 'Circle';
state.controls.graphDrawPrimary.Value = '[1 1]';
state.controls.graphDrawSecondary.Value = '2';
state.controls.graphDrawColor.Value = 'Orange';
state.controls.graphDrawStyle.Value = 'Dotted';
fig.UserData = state;
ti92GraphDrawingCallback(state.controls.graphDrawList, [], 'add');
state = fig.UserData;
assert_isequal(numel(state.graphDrawObjects), 1);
assert_isequal(state.graphDrawObjects.color, 'Orange');
assert_istrue(contains(state.controls.graphDrawList.Items{1}, 'Circle'));

state.controls.graphDrawType.Value = 'Text';
state.controls.graphDrawPrimary.Value = '[0 0]';
state.controls.graphDrawSecondary.Value = 'origin';
fig.UserData = state;
ti92GraphDrawingCallback(state.controls.graphDrawList, [], 'add');
state = fig.UserData;
assert_isequal(numel(state.graphDrawObjects), 2);

state.controls.graphDrawList.Value = state.controls.graphDrawList.Items{1};
state.controls.graphDrawType.Value = 'Line';
state.controls.graphDrawPrimary.Value = '[-1 -1]';
state.controls.graphDrawSecondary.Value = '[1 1]';
fig.UserData = state;
ti92GraphDrawingCallback(state.controls.graphDrawList, [], 'replace');
state = fig.UserData;
assert_isequal(state.graphDrawObjects(1).type, 'Line');

ti92Plot2DCallback(state.controls.graphDrawList, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.graphAxes));
assert_istrue(numel(state.controls.graphAxes.Children) >= 4);
legends = findall(state.controls.graphRenderFigure, 'Type', 'legend');
assert_isequal(numel(legends), 1);
assert_isequal(char(legends(1).AutoUpdate), 'off');
assert_isequal(reshape(legends(1).String, 1, []), {'y1', 'y2'});

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(numel(session.graph.drawings), 2);
database = ti92CaptureGraphDatabase(state);
assert_isequal(numel(database.graph.drawings), 2);

state.graphDrawObjects = struct('type', {}, 'primary', {}, ...
'secondary', {}, 'color', {}, 'style', {});
state = ti92ApplyGraphDatabase(state, database);
assert_isequal(numel(state.graphDrawObjects), 2);
assert_isequal(numel(state.controls.graphDrawList.Items), 2);
fig.UserData = state;

state.controls.graphDrawList.Value = state.controls.graphDrawList.Items{1};
fig.UserData = state;
ti92GraphDrawingCallback(state.controls.graphDrawList, [], 'delete');
state = fig.UserData;
assert_isequal(numel(state.graphDrawObjects), 1);
ti92GraphDrawingCallback(state.controls.graphDrawList, [], 'clear');
state = fig.UserData;
assert_istrue(isempty(state.graphDrawObjects));
assert_isequal(state.controls.graphDrawList.Items, {'No drawings'});
close(fig);
%=============================================================================
