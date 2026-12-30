%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
evalin('base', 'clear(''ti92_gdb_test'', ''ti92_gdb_command'')');

fig = Ti('Visible', 'off');
state = fig.UserData;
state.graphMode = 'Polar';
state.angleMode = 'DEG';
state.complexFormat = 'Polar';
state.controls.modeGraphMode.Value = 'Polar';
state.controls.graphExpression.Value = 'x.^2; sin(x)';
state.graphQuickSnapshot = 'x.^2; sin(x)';
state.controls.graphFunctionTable.Data{1, 3} = 'x.^2';
state.controls.graphFunctionTable.Data{1, 4} = 'Thick';
state.controls.graphStyle.Value = 'Thick';
state.controls.xMin.Value = -4;
state.controls.xMax.Value = 8;
state.controls.yMin.Value = -3;
state.controls.yMax.Value = 9;
state.controls.graphGrid.Value = false;
state.controls.graphAxesVisible.Value = false;
state.controls.graphEqual.Value = true;
state.controls.advancedGraphMode.Value = 'Polar';
state.controls.advancedExpression1.Value = '2*cos(3*t)';
state.controls.advancedStart.Value = 0;
state.controls.advancedEnd.Value = 2*pi;
state.controls.sequenceExpression.Value = 'n.^2';
state.controls.surfaceExpression.Value = 'x.^2-y.^2';
state.controls.surfaceRange.Value = 4;
state.controls.tableStart.Value = -2;
state.controls.tableEnd.Value = 2;
state.controls.tableStep.Value = 0.25;
state.graphDrawObjects = ti92CreateGraphDrawing( ...
'Circle', '[1 2]', '3', 'Red', 'Dashed');

database = ti92CaptureGraphDatabase(state);
assert_istrue(ti92IsGraphDatabase(database));
assert_isequal(database.settings.graphMode, 'Polar');
assert_isequal(database.graph.functions{1, 4}, 'Thick');
assert_isfalse(database.graph.grid);
assert_isequal(database.advanced.expression1, '2*cos(3*t)');
assert_isequal(database.surface.range, 4);
assert_isequal(database.graph.drawings.type, 'Circle');

state.graphMode = 'Function';
state.controls.xMin.Value = -10;
state.controls.graphGrid.Value = true;
state = ti92ApplyGraphDatabase(state, database);
assert_isequal(state.graphMode, 'Polar');
assert_isequal(state.angleMode, 'DEG');
assert_isequal(state.complexFormat, 'Polar');
assert_isequal(state.controls.xMin.Value, -4);
assert_isfalse(state.controls.graphGrid.Value);
assert_istrue(state.controls.graphEqual.Value);
assert_isequal(state.controls.sequenceExpression.Value, 'n.^2');
assert_isequal(state.controls.surfaceExpression.Value, 'x.^2-y.^2');
assert_isequal(state.controls.tableStep.Value, 0.25);
assert_isequal(state.graphDrawObjects.type, 'Circle');
assert_istrue(contains(state.controls.graphDrawList.Items{1}, 'Circle'));

state.controls.graphDatabaseName.Value = 'ti92_gdb_test';
fig.UserData = state;
ti92StoreGraphDatabaseCallback(state.controls.graphDatabaseStore, []);
state = fig.UserData;
stored = evalin('base', 'ti92_gdb_test');
assert_istrue(ti92IsGraphDatabase(stored));
info = ti92WorkspaceVariableInfo();
info = info(strcmp({info.name}, 'ti92_gdb_test'));
assert_isequal(ti92VariableType(info), 'Graph DB');

state.controls.xMin.Value = -20;
fig.UserData = state;
ti92RecallGraphDatabaseCallback(state.controls.graphDatabaseRecall, []);
state = fig.UserData;
assert_isequal(state.controls.xMin.Value, -4);
assert_istrue(contains(state.controls.graphPreview.Items{1}, 'Recalled'));

state.controls.xMin.Value = -6;
state.controls.input.Value = 'StoGDB(ti92_gdb_command)';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_istrue(ti92IsGraphDatabase(evalin('base', 'ti92_gdb_command')));
state.controls.xMin.Value = -30;
state.controls.input.Value = 'RclGDB ti92_gdb_command';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.controls.xMin.Value, -6);
assert_istrue(contains(state.history{end}, 'Recalled graph database'));

state.controls.variableTypeFilter.Value = 'Graph DB';
state = ti92RefreshVariableControls(state, 'ti92_gdb_test', '');
assert_istrue(any(strcmp(state.variableViewNames, 'ti92_gdb_test')));
assert_isfalse(any(strcmp(state.variableViewNames, 'ans')));

session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_isequal(session.graph.databaseName, 'ti92_gdb_command');
legacy = session;
legacy.graph = rmfield(legacy.graph, 'databaseName');
state = ti92ApplySession(state, legacy);
assert_isequal(state.controls.graphDatabaseName.Value, 'gdb1');
close(fig);
evalin('base', 'clear(''ti92_gdb_test'', ''ti92_gdb_command'')');
%=============================================================================
