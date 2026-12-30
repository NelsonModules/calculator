%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);

fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.tableStart.Value = -1;
state.controls.tableEnd.Value = 1;
state.controls.tableStep.Value = 1;
[state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(size(values), [3 3]);
assert_isequal(columns, {'x', 'y1', 'y2'});

state.graphMode = 'Parametric';
state.controls.advancedExpression1.Value = 't';
state.controls.advancedExpression2.Value = 't.^2';
[state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(columns, {'t', 'x', 'y'});
assert_isequal(values(:, 2), [-1; 0; 1]);
assert_isequal(values(:, 3), [1; 0; 1]);
state.tableGraphMode = 'Function';
state = ti92ConfigureTableForGraphMode(state);
assert_istrue(contains(state.controls.tableExpression.Value, 't.^2'));

state.graphMode = 'Polar';
state.controls.advancedExpression1.Value = '1';
state.controls.tableStart.Value = 0;
state.controls.tableEnd.Value = pi / 2;
state.controls.tableStep.Value = pi / 2;
[state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(columns, {'t', 'r', 'x', 'y'});
assert_isapprox(values(end, 3:4), [0 1], 1e-12);

state.graphMode = 'Sequence';
state.controls.sequenceExpression.Value = 'n.^2';
state.controls.sequenceInitial.Value = '[]';
state.controls.tableStart.Value = 0;
state.controls.tableEnd.Value = 3;
state.controls.tableStep.Value = 1;
[state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(columns, {'n', 'u(n)'});
assert_isequal(values(:, 2), [0; 1; 4; 9]);

state.graphMode = 'Differential Eq.';
state.controls.advancedExpression1.Value = 'y';
state.controls.advancedExpression2.Value = '1';
state.controls.advancedOdeMethod.Value = 'RK4';
state.controls.advancedOdeSteps.Value = 20;
state.controls.tableStart.Value = 0;
state.controls.tableEnd.Value = 1;
state.controls.tableStep.Value = 0.1;
[state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(columns, {'t', 'y1'});
assert_isequal(size(values), [21 2]);
assert_isapprox(values(end, 2), exp(1), 1e-5);

state.graphMode = '3D';
state.controls.surfaceExpression.Value = 'x + y';
state.controls.tableStart.Value = -1;
state.controls.tableEnd.Value = 1;
state.controls.tableStep.Value = 1;
[state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(columns, {'x', 'y', 'z'});
assert_isequal(size(values), [9 3]);
assert_isequal(values(:, 3), values(:, 1) + values(:, 2));

state.controls.tableMode.Value = 'Manual';
state.tableGraphMode = 'Function';
state = ti92ConfigureTableForGraphMode(state);
assert_isequal(state.controls.tableMode.Value, 'Automatic');
assert_istrue(isempty(state.tableData));
assert_isequal(state.tableGraphMode, '3D');
assert_isequal(char(state.controls.tableExpression.Editable), 'off');
assert_isequal(char(state.controls.tableSendToGraph.Enable), 'off');
fig.UserData = state;
ti92GenerateTableCallback(state.controls.tableGenerateButton, []);
state = fig.UserData;
assert_isequal(reshape(state.controls.tableOutput.ColumnName, 1, []), {'x', 'y', 'z'});
assert_isequal(size(state.controls.tableOutput.Data), [441 3]);
ti92SendTableToDataCallback(state.controls.tableOutput, []);
state = fig.UserData;
assert_isequal(reshape(state.controls.dataTable.ColumnName, 1, []), {'x', 'y', 'z'});
assert_isequal(state.controls.dataColumns.Value, 3);
close(fig);
%=============================================================================
