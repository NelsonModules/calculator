%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
expression = '[y(2); -y(1)]';
initial = '[1 0]';
%=============================================================================
[ok, text, result, t, y] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Trajectory', 'undefined_parameter');
assert_istrue(ok, text);
assert_isequal(size(result), [401 3]);
assert_isequal(result(:, 1), t);
assert_isequal(result(:, 2:3), y);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Final state', '1');
assert_istrue(ok, text);
assert_istrue(max(abs(result - [1 0])) < 1e-7);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'State at time', 'pi/2');
assert_istrue(ok, text);
assert_istrue(max(abs(result - [0 -1])) < 1e-6);
%=============================================================================
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Component extrema', '1');
assert_istrue(ok, text);
assert_isapprox(result.minimum, -1, 1e-7);
assert_isapprox(result.maximum, 1, 1e-7);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Time integral', '1');
assert_istrue(ok, text);
assert_istrue(max(abs(result)) < 1e-7);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Time average', '1');
assert_istrue(ok, text);
assert_istrue(max(abs(result)) < 1e-8);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Norm trajectory', '1');
assert_istrue(ok, text);
assert_isapprox(result(:, 2), ones(401, 1), 1e-8);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Phase portrait', '1');
assert_istrue(ok, text);
assert_isequal(size(result), [401 2]);
%=============================================================================
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Zero crossings', '1');
assert_istrue(ok, text);
assert_isapprox(result, [pi / 2; 3 * pi / 2], 1e-6);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'First target crossing', '[1 0]');
assert_istrue(ok, text);
assert_isapprox(result, pi / 2, 1e-6);
%=============================================================================
[ok, text, result] = ti92OdeAnalysisCalculate( ...
'y - y^3', '0.2', 0, 1, 'RK4', 100, 'Equilibrium scan', '[-2 2]');
assert_istrue(ok, text);
assert_isapprox(result, [-1; 0; 1], 1e-9);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
'y - y^3', '0.2', 0, 1, 'RK4', 100, 'Equilibrium stability', '[-2 2]');
assert_istrue(ok, text);
assert_isapprox(result.eigenvalues, [-2; 1; -2], 1e-6);
assert_isequal(result.classification, {'stable'; 'unstable'; 'stable'});
%=============================================================================
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 1, 'RK4', 100, 'Jacobian at state', '[0 0]');
assert_istrue(ok, text);
assert_istrue(max(abs(result(:) - [0; -1; 1; 0])) < 1e-8);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 1, 'RK4', 100, 'Linearized eigenvalues', '[0 0]');
assert_istrue(ok, text);
assert_isapprox(sort(abs(result)), [1; 1], 1e-8);
%=============================================================================
[ok, text, eulerError] = ti92OdeAnalysisCalculate( ...
'y', '1', 0, 1, 'RK4', 40, 'Euler final error', '1');
assert_istrue(ok, text);
assert_istrue(eulerError > 0.02);
[ok, text, rk4Error] = ti92OdeAnalysisCalculate( ...
'y', '1', 0, 1, 'RK4', 40, 'RK4 final error', '1');
assert_istrue(ok, text);
assert_istrue(rk4Error < 1e-6);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
'y', '1', 0, 1, 'RK4', 40, 'Solver comparison', '1');
assert_istrue(ok, text);
assert_isequal(result.eulerError, eulerError);
assert_isequal(result.rk4Error, rk4Error);
%=============================================================================
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Step statistics', '1');
assert_istrue(ok, text);
assert_isequal(result.pointCount, 401);
assert_isequal(result.stepCount, 400);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
'y', '1', 0, 1, 'RK4', 100, 'Direction field', '7');
assert_istrue(ok, text);
assert_isequal(size(result), [49 4]);
[ok, text, result] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 2 * pi, 'RK4', 400, 'Energy drift', '1');
assert_istrue(ok, text);
assert_istrue(result.maximumDeviation < 1e-8);
%=============================================================================
[ok, text] = ti92OdeAnalysisCalculate( ...
'y', '1', 0, 1, 'RK4', 100, 'Phase portrait', '1');
assert_isfalse(ok);
[ok, text] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 1, 'RK4', 100, 'Component extrema', '3');
assert_isfalse(ok);
[ok, text] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 1, 'RK4', 100, 'State at time', '2');
assert_isfalse(ok);
[ok, text] = ti92OdeAnalysisCalculate( ...
'y', '1', 0, 1, 'RK4', 100, 'Equilibrium scan', '[2 -2]');
assert_isfalse(ok);
[ok, text] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 1, 'RK4', 100, 'Jacobian at state', '[0]');
assert_isfalse(ok);
[ok, text] = ti92OdeAnalysisCalculate( ...
expression, initial, 0, 1, 'RK4', 100, 'Direction field', '7');
assert_isfalse(ok);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.odeAnalysisExpression.Value = expression;
state.controls.odeAnalysisInitial.Value = initial;
state.controls.odeAnalysisFirst.Value = 0;
state.controls.odeAnalysisLast.Value = 2 * pi;
state.controls.odeAnalysisMethod.Value = 'RK4';
state.controls.odeAnalysisSteps.Value = 200;
state.controls.odeAnalysisOperation.Value = 'Phase portrait';
state.controls = ti92ConfigureOdeAnalysisOperation(state.controls);
fig.UserData = state;
ti92OdeAnalysisPlotCallback(state.controls.odeAnalysisOperation, []);
state = fig.UserData;
assert_isequal(size(state.odeAnalysisResult), [201 2]);
assert_istrue(isgraphics(state.controls.graphFigure));
close(state.controls.graphFigure);
close(fig);
%=============================================================================
