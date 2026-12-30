%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, result] = ti92CalculusCalculate( ...
'x.^3', 'x', 2, 0, 1, 'First derivative', 6);
assert_istrue(ok, text);
assert_isapprox(result, 12, 1e-8);
[ok, text, result] = ti92CalculusCalculate( ...
'x.^3', 'x', 2, 0, 1, 'Second derivative', 6);
assert_istrue(ok, text);
assert_isapprox(result, 12, 1e-6);
[ok, text, result] = ti92CalculusCalculate( ...
'x.^5', 'x', 2, 0, 1, 'Nth derivative', 3);
assert_istrue(ok, text);
assert_isapprox(result, 240, 1e-5);
%=============================================================================
[ok, text, result] = ti92CalculusCalculate( ...
'sin(x)', 'x', 0, 0, pi, 'Definite integral', 6);
assert_istrue(ok, text);
assert_isapprox(result, 2, 1e-10);
[ok, text, result] = ti92CalculusCalculate( ...
'x.^2 - 2', 'x', 1, 0, 2, 'Root near point', 6);
assert_istrue(ok, text);
assert_isapprox(result, sqrt(2), 1e-10);
[ok, text, result] = ti92CalculusCalculate( ...
'sin(x)', 'x', 0, -pi, pi, 'All roots in range', 401);
assert_istrue(ok, text);
assert_istrue(numel(result) == 3);
assert_istrue(max(abs(result - [-pi; 0; pi])) < 1e-8);
%=============================================================================
[ok, text, result] = ti92CalculusCalculate( ...
'(x - 2).^2', 'x', 0, -1, 5, 'Minimum', 6);
assert_istrue(ok, text);
assert_istrue(max(abs(result - [2 0])) < 1e-7);
[ok, text, result] = ti92CalculusCalculate( ...
'-(x - 1).^2 + 3', 'x', 0, -1, 4, 'Maximum', 6);
assert_istrue(ok, text);
assert_istrue(max(abs(result - [1 3])) < 1e-7);
[ok, text, result] = ti92CalculusCalculate( ...
'x.^3 - 3*x', 'x', 0, -2, 2, 'Stationary points', 401);
assert_istrue(ok, text);
assert_istrue(max(abs(result - [-1; 1])) < 1e-6);
[ok, text, result] = ti92CalculusCalculate( ...
'x.^3', 'x', 0, -1, 1, 'Inflection points', 401);
assert_istrue(ok, text);
assert_istrue(abs(result) < 1e-5);
%=============================================================================
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 1, 4, 'Finite sum', 6);
assert_istrue(ok, text);
assert_isequal(result, 10);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 1, 4, 'Finite product', 6);
assert_istrue(ok, text);
assert_isequal(result, 24);
[ok, text, left] = ti92CalculusCalculate( ...
'sin(x)./x', 'x', 0, 0, 1, 'Left limit', 6);
assert_istrue(ok, text);
[ok, text, right] = ti92CalculusCalculate( ...
'sin(x)./x', 'x', 0, 0, 1, 'Right limit', 6);
assert_istrue(ok, text);
[ok, text, result] = ti92CalculusCalculate( ...
'sin(x)./x', 'x', 0, 0, 1, 'Two-sided limit', 6);
assert_istrue(ok, text);
assert_istrue(max(abs([left right result] - 1)) < 1e-8);
%=============================================================================
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 0, 1, 'Arc length', 6);
assert_istrue(ok, text);
assert_isapprox(result, sqrt(2), 1e-8);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 0, 2, 'Mean value', 6);
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-12);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 0, 1, 'RMS value', 6);
assert_istrue(ok, text);
assert_isapprox(result, 1 / sqrt(3), 1e-10);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, -1, 1, 'Absolute area', 6);
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-10);
[ok, text, result] = ti92CalculusCalculate( ...
'x', 'x', 0, 0, 1, 'Volume about x-axis', 6);
assert_istrue(ok, text);
assert_isapprox(result, pi / 3, 1e-10);
[ok, text, result] = ti92CalculusCalculate( ...
'x', 'x', 0, 0, 1, 'Surface about x-axis', 6);
assert_istrue(ok, text);
assert_isapprox(result, pi * sqrt(2), 1e-7);
%=============================================================================
[ok, text, coefficients] = ti92CalculusCalculate( ...
'exp(x)', 'x', 0, 0, 1, 'Taylor coefficients', 3);
assert_istrue(ok, text);
assert_istrue(max(abs(coefficients - [1 1 1 / 2 1 / 6])) < 1e-5);
[ok, text, result] = ti92CalculusCalculate( ...
'exp(x)', 'x', 0, 0, 1, 'Taylor value', [3 0.5]);
assert_istrue(ok, text);
assert_isapprox(result, sum([1 0.5 0.5^2 / 2 0.5^3 / 6]), 1e-5);
[ok, text, result] = ti92CalculusCalculate('x.^2', 'x', 1, 0, 2, 'Secant slope', 6);
assert_istrue(ok, text);
assert_isequal(result, 2);
[ok, text, result] = ti92CalculusCalculate('x.^2', 'x', 1, 0, 2, 'Tangent line', 6);
assert_istrue(ok, text);
assert_istrue(max(abs(result - [2 -1])) < 1e-8);
%=============================================================================
[ok, text, result] = ti92CalculusCalculate( ...
'x.^2 - 2', 'x', 1, 0, 2, 'Newton iterations', 5);
assert_istrue(ok, text);
assert_isequal(size(result), [6 3]);
assert_isapprox(result(end, 2), sqrt(2), 1e-10);
[ok, text, result] = ti92CalculusCalculate('x.^2', 'x', 0, 0, 1, 'Function table', 5);
assert_istrue(ok, text);
assert_isequal(size(result), [5 2]);
assert_isequal(result(end, :), [1 1]);
[ok, text, result] = ti92CalculusCalculate('x.^2', 'x', 0, 0, 1, 'Derivative table', 5);
assert_istrue(ok, text);
assert_istrue(max(abs(result(:, 2) - 2 * result(:, 1))) < 1e-8);
[ok, text, result] = ti92CalculusCalculate( ...
'x', 'x', 0, 0, 1, 'Cumulative integral', 5);
assert_istrue(ok, text);
assert_isequal(size(result), [5 3]);
assert_isapprox(result(end, 3), 0.5, 1e-12);
[ok, text, result] = ti92CalculusCalculate( ...
'ones(size(x))', 'x', 0, 0, 2 * pi, 'Fourier coefficients', 3);
assert_istrue(ok, text);
assert_isapprox(result(1, :), [0 2 0], 1e-10);
tail = result(2:end, 2:3);
assert_istrue(max(abs(tail(:))) < 1e-9);
%=============================================================================
[ok, text] = ti92CalculusCalculate('x', 'x', 0, 0, 1, 'Nth derivative', 9);
assert_isfalse(ok);
[ok, text] = ti92CalculusCalculate('x', 'x', 0, 1, 0, 'Definite integral', 6);
assert_isfalse(ok);
[ok, text] = ti92CalculusCalculate('1./x', 'x', 0, -1, 1, 'Two-sided limit', 6);
assert_isfalse(ok);
[ok, text] = ti92CalculusCalculate('x', 'x', 0, 0, 1, 'Function table', 1);
assert_isfalse(ok);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.calculusExpression.Value = 'x.^3 - 3*x';
state.controls.calculusLower.Value = -2;
state.controls.calculusUpper.Value = 2;
state.controls.calculusOperation.Value = 'Stationary points';
state.controls.calculusParameter.Value = '401';
state.controls = ti92ConfigureCalculusOperation(state.controls);
fig.UserData = state;
ti92CalculusPlotCallback(state.controls.calculusOperation, []);
state = fig.UserData;
assert_istrue(numel(state.calculusResult) == 2);
assert_istrue(isgraphics(state.controls.graphFigure));
close(state.controls.graphFigure);
close(fig);
%=============================================================================
