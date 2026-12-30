% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[command, arguments] = ti92ParseTableCommand('Table u^2,u');
assert_isequal(command, 'table');
assert_isequal(arguments, {'u^2', 'u'});
[command, arguments] = ti92ParseTableCommand('setTable("Independent","Ask")');
assert_isequal(command, 'settable');
assert_isequal(numel(arguments), 2);
[command, unused] = ti92ParseTableCommand('tableau + 1');
assert_istrue(isempty(command));

fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, 'tblStart');
assert_istrue(handled && ok);
assert_isequal(value, -5);
[unused, state, ok, unused, unused] = ...
ti92GraphEnvironmentCommand(state, '2 -> tblStart');
assert_istrue(ok);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, '-0.5 -> @tbl');
assert_istrue(ok);
assert_isequal(value, -0.5);
[unused, state, ok, unused, value] = ...
ti92GraphEnvironmentCommand(state, '@tbl');
assert_istrue(ok);
assert_isequal(value, -0.5);
[unused, state, ok, unused, unused] = ...
ti92GraphEnvironmentCommand(state, 'tblStart + @tbl -> tblInput');
assert_istrue(ok);
assert_isequal(state.controls.tableManualX.Value, 1.5);
[unused, state, ok, text, unused] = ...
ti92GraphEnvironmentCommand(state, '0 -> deltaTbl');
assert_isfalse(ok);
assert_istrue(contains(text, 'nonzero'));

[handled, state, ok, text, value] = ti92TableCommand( ...
state, 'setTable("Graph <-> Table","On")');
assert_istrue(handled && ok, text);
assert_isequal(value, 'Off');
assert_istrue(state.tableGraphLink);
assert_istrue(state.controls.tableGraphLink.Value);
state.controls.xMin.Value = -1;
state.controls.xMax.Value = 1;
state.controls.graphExpression.Value = 'x';
[state, ok, text, values, unused] = ti92GenerateGraphModeTable(state);
assert_istrue(ok, text);
assert_isequal(size(values, 1), 239);
[unused, state, ok, unused, value] = ti92TableCommand( ...
state, 'setTable("Graph <-> Table","Off")');
assert_istrue(ok);
assert_isequal(value, 'On');

state.controls.tableStart.Value = -1;
state.controls.tableEnd.Value = 1;
state.controls.tableStep.Value = 1;
[unused, state, ok, text, values] = ti92TableCommand(state, 'Table u^2,u');
assert_istrue(ok, text);
assert_isequal(values, [-1 1; 0 0; 1 1]);
assert_isequal(state.controls.graphExpression.Value, 'x^2');
assert_isequal(reshape(state.controls.tableOutput.ColumnName, 1, []), {'x', 'y1'});
assert_isequal(state.controls.tabs.SelectedTab, state.controls.tableTab);

state.graphMode = 'Parametric';
state.controls.modeGraphMode.Value = 'Parametric';
[unused, state, ok, text, values] = ...
ti92TableCommand(state, 'Table s,s^2,s');
assert_istrue(ok, text);
assert_isequal(values, [-1 -1 1; 0 0 0; 1 1 1]);
assert_isequal(state.controls.advancedExpression1.Value, 't');
assert_isequal(state.controls.advancedExpression2.Value, 't^2');

state.graphMode = 'Polar';
state.controls.modeGraphMode.Value = 'Polar';
state.controls.tableStart.Value = 0;
state.controls.tableEnd.Value = pi / 2;
state.controls.tableStep.Value = pi / 2;
[unused, state, ok, text, values] = ti92TableCommand(state, 'Table 1,q');
assert_istrue(ok, text);
assert_isequal(size(values), [2 4]);
assert_isapprox(values(end, 3:4), [0 1], 1e-12);

[unused, state, ok, text, value] = ...
ti92TableCommand(state, 'setTable("Independent","Ask")');
assert_istrue(ok, text);
assert_isequal(value, 'Auto');
assert_isequal(state.controls.tableMode.Value, 'Manual');
state.controls.tableManualX.Value = pi;
state.tableData = [];
[state, ok, text, values, columns] = ti92ManualGraphTableData(state);
assert_istrue(ok, text);
assert_isequal(columns, {'t', 'r', 'x', 'y'});
assert_isapprox(values, [pi 1 -1 0], 1e-12);
state.tableData = values;
[unused, state, ok, text, unused] = ti92TableCommand(state, 'ClrTable');
assert_istrue(ok, text);
assert_istrue(isempty(state.tableData));
[unused, state, ok, text, unused] = ti92TableCommand(state, 'DispTbl');
assert_istrue(ok, text);
assert_isequal(state.controls.tabs.SelectedTab, state.controls.tableTab);
state.controls.tableStart.Value = 7;
state.controls.tableStep.Value = 0.25;
[unused, state, ok, text, unused] = ti92TableCommand(state, 'DispTbl');
assert_istrue(ok, text);
assert_isequal(state.controls.tableStart.Value, 7);
assert_isequal(state.controls.tableStep.Value, 0.25);
[unused, state, ok, unused, unused] = ...
ti92TableCommand(state, 'setTable("Independent","Auto")');
assert_istrue(ok);
[unused, unused, ok, text, unused] = ti92TableCommand(state, 'ClrTable');
assert_isfalse(ok);
assert_istrue(contains(text, 'Independent Ask'));

state.graphMode = 'Sequence';
[unused, unused, ok, text, unused] = ti92TableCommand(state, 'Table n^2,n');
assert_isfalse(ok);
assert_istrue(contains(text, 'Function, Parametric, and Polar'));
state.graphMode = 'Function';
state.controls.modeGraphMode.Value = 'Function';
state.tableGraphLink = true;
session = ti92CaptureSession(state);
assert_isequal(session.version, 22);
assert_istrue(session.apps.table.graphLink);
state.tableGraphLink = false;
state = ti92ApplySession(state, session);
assert_istrue(state.tableGraphLink);
assert_istrue(state.controls.tableGraphLink.Value);
database = ti92CaptureGraphDatabase(state);
assert_istrue(database.table.graphLink);
state.tableGraphLink = false;
state = ti92ApplyGraphDatabase(state, database);
assert_istrue(state.tableGraphLink);

state.controls.input.Value = '4 -> tblStart';
fig.UserData = state;
ti92EvaluateCallback(state.controls.input, []);
state = fig.UserData;
assert_isequal(state.controls.tableStart.Value, 4);
assert_istrue(contains(state.history{end}, '4'));
close(fig);
%=============================================================================
