%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
assert_isequal(numel(state.controls.solverOperation.Items), 24);
assert_isequal(state.controls.solverOperation.Value, 'Root near guess');
assert_isequal(char(state.controls.solverParameter.Enable), 'off');
assert_istrue(isempty(state.solverResult));
state.controls.solverOperation.Value = 'System Newton table';
state.controls = ti92ConfigureSolverOperation(state.controls);
assert_isequal(char(state.controls.solverParameter.Enable), 'on');
assert_isequal(state.controls.solverParameterLabel.Text, 'Steps');
state.controls.solverExpression.Value = 'x+y=3; x-y=1';
state.controls.solverVariables.Value = 'x,y';
state.controls.solverGuess.Value = '1,1';
state.controls.solverParameter.Value = '20';
fig.UserData = state;
ti92SolverCalculateCallback(state.controls.solverOperation, []);
state = fig.UserData;
assert_istrue(size(state.solverResult, 1) >= 2);
assert_istrue(state.solverResult(end, 2) < 1e-10);
ti92SolverToDataCallback(state.controls.solverOperation, []);
state = fig.UserData;
assert_isequal(state.controls.dataTable.Data, state.solverResult);
assert_isequal(state.controls.dataName.Value, 'solution1');
%=============================================================================
state.controls.solverExpression.Value = 'x^2-2';
state.controls.solverVariables.Value = 'x';
state.controls.solverGuess.Value = '1';
state.controls.solverMin.Value = 0;
state.controls.solverMax.Value = 2;
state.controls.solverOperation.Value = 'Root near guess';
state.controls = ti92ConfigureSolverOperation(state.controls);
fig.UserData = state;
ti92SolverPlotCallback(state.controls.solverOperation, []);
state = fig.UserData;
assert_isapprox(state.solverResult, sqrt(2), 1e-8);
assert_istrue(isfield(state.controls, 'graphFigure'));
assert_istrue(isgraphics(state.controls.graphFigure));
%=============================================================================
state.controls.solverOperation.Value = 'System Newton table';
state.controls.solverParameter.Value = '12';
state.controls = ti92ConfigureSolverOperation(state.controls);
state.solverResult = [0 1 1 1; 1 0 2 1];
session = ti92CaptureSession(state);
assert_isequal(session.apps.solver.operation, 'System Newton table');
assert_isequal(session.apps.solver.parameter, '12');
assert_isequal(session.apps.solver.result, state.solverResult);
state.controls.solverOperation.Value = 'Root near guess';
state.controls.solverParameter.Value = '20';
state.solverResult = [];
state = ti92ApplySession(state, session);
assert_isequal(state.controls.solverOperation.Value, 'System Newton table');
assert_isequal(state.controls.solverParameter.Value, '12');
assert_isequal(char(state.controls.solverParameter.Enable), 'on');
assert_isequal(state.solverResult, [0 1 1 1; 1 0 2 1]);
legacySession = session;
legacySession.apps.solver = rmfield(legacySession.apps.solver, ...
{'operation', 'parameter', 'result'});
state = ti92ApplySession(state, legacySession);
assert_isequal(state.controls.solverOperation.Value, 'Root near guess');
assert_isequal(state.controls.solverParameter.Value, '20');
assert_isequal(char(state.controls.solverParameter.Enable), 'off');
assert_istrue(isempty(state.solverResult));
%=============================================================================
if isfield(state.controls, 'graphFigure') && isgraphics(state.controls.graphFigure)
  close(state.controls.graphFigure);
end
close(fig);
%=============================================================================
