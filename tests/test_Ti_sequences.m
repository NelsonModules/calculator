%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, result, nValues, terms] = ti92SequenceCalculate( ...
'u(n-1) + u(n-2)', '[0 1]', 0, 10, 'Terms', 0);
assert_istrue(ok, text);
assert_isequal(nValues, 0:10);
assert_isequal(terms, [0 1 1 2 3 5 8 13 21 34 55]);
assert_isequal(result(:, 2).', terms);
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', 0, 5, ...
'Partial sums', 0);
assert_istrue(ok, text);
assert_isequal(result(:, 2).', [0 1 5 14 30 55]);
[ok, text, result] = ti92SequenceCalculate('n + 1', '[]', 0, 4, ...
'Partial products', 0);
assert_istrue(ok, text);
assert_isequal(result(:, 2).', [1 2 6 24 120]);
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', 0, 5, ...
'First differences', 0);
assert_istrue(ok, text);
assert_isequal(result(:, 2).', [1 3 5 7 9]);
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', 0, 5, ...
'Second differences', 0);
assert_istrue(ok, text);
assert_isequal(result(:, 2).', [2 2 2 2]);
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('2.^n', '[]', 0, 6, 'Ratios', 0);
assert_istrue(ok, text);
assert_isequal(result(:, 2).', 2 * ones(1, 6));
[ok, text, result] = ti92SequenceCalculate('n + 1', '[]', 0, 4, ...
'Running mean', 0);
assert_istrue(ok, text);
assert_isequal(result(:, 2).', [1 1.5 2 2.5 3]);
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('n + 1', '[]', 0, 4, ...
'Statistics', 0);
assert_istrue(ok, text);
assert_isequal(result.count, 5);
assert_isequal(result.minimum, 1);
assert_isequal(result.maximum, 5);
assert_isequal(result.mean, 3);
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', 0, 8, ...
'Monotonicity', 0);
assert_istrue(ok, text);
assert_isequal(result, 'Strictly increasing');
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('1 + 0.5.^n', '[]', 0, 12, ...
'Aitken limit', 0);
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-12);
[ok, text, result] = ti92SequenceCalculate('0.5.^n', '[]', 0, 12, ...
'Infinite sum estimate', 0);
assert_istrue(ok, text);
assert_isapprox(result, 2, 1e-12);
[ok, text, result] = ti92SequenceCalculate('1./(n+1)', '[]', 0, 30, ...
'Limit estimate', 0);
assert_istrue(ok, text);
assert_isapprox(result.estimate, 1 / 31, 1e-12);
assert_isfalse(result.converged);
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', 0, 10, ...
'Find first >= target', 20);
assert_istrue(ok, text);
assert_isequal(result, [5 25]);
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', 0, 10, ...
'Find nearest target', 20);
assert_istrue(ok, text);
assert_isequal(result, [4 16]);
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('u(n-1) + u(n-2)', '[0 1]', ...
0, 12, 'Linear recurrence fit', 2);
assert_istrue(ok, text);
assert_isapprox(result.coefficients, [1 1], 1e-10);
assert_istrue(result.rmse < 1e-10);
[ok, text, result] = ti92SequenceCalculate('n.^2', '[]', -3, 3, ...
'Polynomial model', 2);
assert_istrue(ok, text);
assert_isapprox(result.coefficients, [1 0 0], 1e-10);
[ok, text, result] = ti92SequenceCalculate('3*n + 2', '[]', 0, 8, ...
'Arithmetic model', 0);
assert_istrue(ok, text);
assert_isapprox([result.difference result.intercept], [3 2], 1e-10);
[ok, text, result] = ti92SequenceCalculate('2*3.^n', '[]', 0, 8, ...
'Geometric model', 0);
assert_istrue(ok, text);
assert_isapprox(result.ratio, 3, 1e-12);
assert_istrue(result.rmse < 1e-10);
%=============================================================================
[ok, text, result] = ti92SequenceCalculate('u(n-2)', '[1]', 0, 4, 'Terms', 0);
assert_isfalse(ok);
assert_istrue(isempty(result));
[ok, text, result] = ti92SequenceCalculate('n', '[]', 0, 4, ...
'Linear recurrence fit', 5);
assert_isfalse(ok);
assert_istrue(isempty(result));
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.sequenceExpression.Value = 'n.^2';
state.controls.sequenceInitial.Value = '[]';
state.controls.sequenceFirst.Value = -4;
state.controls.sequenceLast.Value = 4;
state.controls.sequenceOperation.Value = 'Polynomial model';
state.controls.sequenceParameter.Value = 2;
fig.UserData = state;
ti92SequencePlotCallback(state.controls.sequenceOperation, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.graphFigure));
assert_istrue(isgraphics(state.controls.graphRenderFigure));
assert_isapprox(state.sequenceResult.coefficients, [1 0 0], 1e-10);
close(fig);
%=============================================================================
