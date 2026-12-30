%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
evalin('base', ['clear(''oldmode'', ''currentmode'', ''spanmid'', ', ...
'''oldgrid'', ''oldtable'', ''config'', ''units'')']);

ti92__fig = Ti('Visible', 'off');
assignin('base', 'ti92__programFigure', ti92__fig);
ti92__source = ['setMode("Angle","Degree") -> oldmode', newline, ...
'getMode("Angle") -> currentmode', newline, '-12 -> xmin', newline, ...
'12 -> xmax', newline, 'xmin + xmax -> spanmid', newline, ...
'setGraph("Grid","On") -> oldgrid', newline, ...
'setTable("Independent","Ask") -> oldtable', newline, ...
'getConfg() -> config', newline, 'getUnits() -> units', newline, ...
'Circle 0,0,2', newline, 'FnOff', newline, 'DispTbl'];
[ti92__ok, ti92__text, ti92__translated] = ...
ti92ExecuteProgram(ti92__source, 'TI-BASIC');
assert_istrue(ti92__ok, ti92__text);
assert_istrue(contains(ti92__translated, 'calculator.System(''query'''));
assert_istrue(contains(ti92__translated, 'calculator.System(''setgraphvar'''));
assert_isequal(evalin('base', 'oldmode'), 'RADIAN');
assert_isequal(evalin('base', 'currentmode'), 'DEGREE');
assert_isequal(evalin('base', 'spanmid'), 0);
assert_isequal(evalin('base', 'oldgrid'), 'On');
assert_isequal(evalin('base', 'oldtable'), 'Auto');
assert_isequal(evalin('base', 'units{1}'), 'SI');
assert_isequal(evalin('base', 'config{1,1}'), 'Product Name');

ti92__state = ti92__fig.UserData;
assert_isequal(ti92__state.angleMode, 'DEG');
assert_isequal(ti92__state.controls.xMin.Value, -12);
assert_isequal(ti92__state.controls.xMax.Value, 12);
assert_istrue(ti92__state.controls.graphGrid.Value);
assert_isequal(ti92__state.controls.tableMode.Value, 'Manual');
assert_isequal(ti92__state.graphDrawObjects(end).type, 'Circle');
assert_isfalse(ti92__state.controls.graphFunctionTable.Data{1, 1});
assert_isequal(ti92__state.controls.tabs.SelectedTab, ti92__state.controls.tableTab);

ti92__state.controls.programInput.Value = {'ClrDraw'; 'Circle 1,2,3'};
ti92__fig.UserData = ti92__state;
ti92RunProgramCallback(ti92__state.controls.programInput, []);
ti92__state = ti92__fig.UserData;
assert_isfalse(ti92__state.graphCommandRefresh);
assert_isequal(ti92__state.graphDrawObjects(end).type, 'Circle');
assert_istrue(all(isgraphics(ti92__state.controls.graphAxes)));
assert_istrue(contains(ti92__state.controls.status.Text, 'PRG'), ...
ti92__state.controls.status.Text);

evalin('base', ['clear(''ti92__programFigure'', ''oldmode'', ', ...
'''currentmode'', ''spanmid'', ''oldgrid'', ''oldtable'', ''config'', ', ...
'''units'', ''errornum'')']);
close(ti92__fig);
%=============================================================================
