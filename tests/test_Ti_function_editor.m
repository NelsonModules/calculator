%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
data = ti92DefaultGraphFunctions();
assert_isequal(size(data), [6 4]);
assert_istrue(data{1, 1});
assert_istrue(data{2, 1});
[expressions, labels, styles] = ti92GraphEditorData(data);
assert_isequal(expressions, {'sin(x)', '0.25 * cos(4 * x)'});
assert_isequal(labels, {'y1', 'y2'});
assert_isequal(styles, {'Line', 'Dashed'});
data = ti92GraphFunctionsFromExpression('x^2; 2*x; cos(x)', data);
assert_isequal(data{1, 3}, 'x^2');
assert_isequal(data{2, 3}, '2*x');
assert_istrue(data{3, 1});
values = ti92GraphSampleValues('x^2', [-2 -1 0 1 2]);
assert_isequal(values, [4 1 0 1 4]);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isequal(state.controls.graphFunctionTable.Type, 'uitable');
assert_isequal(size(state.controls.graphFunctionTable.Data), [6 4]);
state.controls.graphFunctionTable.Data = data;
state.controls.graphFunctionTable.Data{1, 4} = 'Thick';
state.controls.graphFunctionTable.Data{2, 4} = 'Dotted';
state.controls.graphFunctionTable.Data{3, 1} = false;
fig.UserData = state;
state.controls.graphFunctionRow.Value = 2;
ti92GraphRowSelectionChanged(state.controls.graphFunctionRow, []);
state = fig.UserData;
assert_istrue(state.controls.graphRowEnabled.Value);
assert_isequal(state.controls.graphStyle.Value, 'Dotted');
state.controls.graphRowEnabled.Value = false;
ti92GraphRowPropertyChanged(state.controls.graphRowEnabled, []);
state = fig.UserData;
assert_isfalse(state.controls.graphFunctionTable.Data{2, 1});
state.controls.graphRowEnabled.Value = true;
ti92GraphRowPropertyChanged(state.controls.graphRowEnabled, []);
state = fig.UserData;
ti92Plot2DCallback(state.controls.graphExpression, []);
state = fig.UserData;
assert_isequal(numel(state.graphTraceX), 2);
assert_isequal(state.graphTraceLabels, {'y1', 'y2'});
assert_isequal(state.controls.graphExpression.Value, 'x^2; 2*x');
assert_isequal(state.controls.graphPreview.Items{1}, ...
'2 function(s), 0 drawing(s) plotted.');
%=============================================================================
state.controls.graphExpression.Value = 'cos(x); sin(x); x/2';
fig.UserData = state;
ti92Plot2DCallback(state.controls.graphExpression, []);
state = fig.UserData;
assert_isequal(numel(state.graphTraceX), 3);
assert_isequal(state.controls.graphFunctionTable.Data{3, 3}, 'x/2');
state.controls.graphFunctionRow.Value = 4;
fig.UserData = state;
ti92GraphEditorCallback(state.controls.graphFunctionRow, 'add');
state = fig.UserData;
assert_isequal(state.controls.graphFunctionTable.Data{4, 3}, '0');
ti92GraphEditorCallback(state.controls.graphFunctionRow, 'clear');
state = fig.UserData;
assert_isfalse(state.controls.graphFunctionTable.Data{4, 1});
assert_isequal(state.controls.graphFunctionTable.Data{4, 3}, '');
%=============================================================================
session = ti92CaptureSession(state);
assert_istrue(isfield(session.graph, 'functions'));
assert_isequal(session.graph.functions{1, 3}, 'cos(x)');
state.controls.graphFunctionTable.Data = ti92DefaultGraphFunctions();
state = ti92ApplySession(state, session);
assert_isequal(state.controls.graphFunctionTable.Data{3, 3}, 'x/2');
legacySession = session;
legacySession.graph = rmfield(legacySession.graph, 'functions');
legacySession.graph.expression = 'exp(-x^2)';
legacySession.graph.style = 'Points';
state = ti92ApplySession(state, legacySession);
assert_isequal(state.controls.graphFunctionTable.Data{1, 3}, 'exp(-x^2)');
assert_isequal(state.controls.graphFunctionTable.Data{1, 4}, 'Points');
assert_isfalse(state.controls.graphFunctionTable.Data{2, 1});
%=============================================================================
close(fig);
%=============================================================================
