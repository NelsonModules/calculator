%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('2 + 3 * 4');
assert_istrue(ok);
assert_isequal(value, 14);
assert_istrue(contains(text, '14'));
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('1 / 3', 'EXACT', 12, 'Normal');
assert_istrue(ok);
assert_isequal(text, '1/3');
[ok, text, value] = ti92EvaluateExpression('1000 / 3', 'APPROX', 6, 'Scientific');
assert_istrue(ok);
assert_isequal(text, '3.33333e+02');
assert_isequal(ti92FormatValue(12345, 'Engineering', 8), '12.345e+3');
[ok, text, value] = ti92EvaluateExpression('1 + 2*i', ...
'APPROX', 8, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok);
assert_isequal(text, '1 + 2*i');
[ok, text, value] = ti92EvaluateExpression('1 + i', ...
'APPROX', 8, 'Normal', 'Polar', 'DEG');
assert_istrue(ok);
assert_istrue(contains(text, '@ 45 deg'));
[ok, text, value] = ti92EvaluateExpression('1 + i', ...
'APPROX', 8, 'Normal', 'Polar', 'GRAD');
assert_istrue(ok);
assert_istrue(contains(text, '@ 50 grad'));
[ok, text, value] = ti92EvaluateExpression('[1 sqrt(3)]', ...
'APPROX', 12, 'Normal', 'Rectangular', 'DEG', 'Cylindrical');
assert_istrue(ok);
assert_isequal(text, '[2 60] deg');
[ok, text, value] = ti92EvaluateExpression('[1 sqrt(3) 2]', ...
'APPROX', 12, 'Normal', 'Rectangular', 'DEG', 'Spherical');
assert_istrue(ok);
assert_isequal(text, '[2.82842712475 60 45] deg');
[ok, text, value] = ti92EvaluateExpression('sqrt(-1)', ...
'APPROX', 8, 'Normal', 'Real', 'RAD');
assert_isfalse(ok);
assert_istrue(contains(text, 'Non-real'));
assert_isapprox(ti92SinGrad(100), 1, 1e-12);
assert_isapprox(ti92CosGrad(200), -1, 1e-12);
assert_isapprox(ti92AsinGrad(1), 100, 1e-12);
assert_isapprox(ti92AtanGrad(1), 50, 1e-12);
assert_isequal(ti92FormatValue(pi, 'Normal', 15), '3.14159265359');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('ti92_test_value = 42');
assert_istrue(ok);
assert_isequal(value, 42);
assert_isequal(evalin('base', 'ti92_test_value'), 42);
evalin('base', 'clear(''ti92_test_value'')');
[ok, text, value] = ti92EvaluateExpression('6 * 7 -> ti92_store_value');
assert_istrue(ok);
assert_isequal(value, 42);
assert_isequal(evalin('base', 'ti92_store_value'), 42);
evalin('base', 'clear(''ti92_store_value'')');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('missing_function_for_ti92(1)');
assert_isfalse(ok);
assert_istrue(~isempty(text));
[ok, text, value] = ti92EvaluateExpression('2 <= 3');
assert_istrue(ok);
assert_istrue(value);
[ok, text, value] = ti92EvaluateExpression('x^2 + 1 -> ti92f(x)');
assert_istrue(ok);
[ok, text, value] = ti92EvaluateExpression('ti92f(3)');
assert_istrue(ok);
assert_isequal(value, 10);
[ok, text, value] = ti92EvaluateExpression('Define ti92g(t)=2*t+1');
assert_istrue(ok);
[ok, text, value] = ti92EvaluateExpression('ti92g(4)');
assert_istrue(ok);
assert_isequal(value, 9);
assignin('base', 'ti92_indexed', [1 2 3]);
[ok, text, value] = ti92EvaluateExpression('10 -> ti92_indexed(2)');
assert_istrue(ok);
assert_isequal(evalin('base', 'ti92_indexed'), [1 10 3]);
assignin('base', 'ans', 99);
[ok, text] = ti92EvaluateExpression('sqrt(-1)', ...
'APPROX', 8, 'Normal', 'Real', 'RAD');
assert_isfalse(ok);
assert_isequal(evalin('base', 'ans'), 99);
evalin('base', 'clear(''ti92f'', ''ti92g'', ''ti92_indexed'')');
%=============================================================================
[ok, text, n, y] = ti92SequenceData( ...
'u(n-1) + u(n-2)', '[0 1]', 0, 10);
assert_istrue(ok, text);
assert_isequal(n, 0:10);
assert_isequal(y, [0 1 1 2 3 5 8 13 21 34 55]);
[ok, text, n, y] = ti92SequenceData('n.^2', '0', -2, 2);
assert_istrue(ok, text);
assert_isequal(y, [4 1 0 1 4]);
[ok, text] = ti92SequenceData('u(n-2)', '[1]', 0, 4);
assert_isfalse(ok);
[ok, text, t, y] = ti92OdeData('y', '1', 0, 1);
assert_istrue(ok, text);
assert_isapprox(y(end), exp(1), 1e-4);
[ok, text, t, y] = ti92OdeData('y', '1', 0, 1, 'Euler', 100);
assert_istrue(ok, text);
assert_istrue(abs(y(end) - exp(1)) < 0.02);
assert_isequal(numel(t), 101);
[ok, text, t, y] = ti92OdeData('y', '1', 0, 1, 'RK4', 20);
assert_istrue(ok, text);
assert_istrue(abs(y(end) - exp(1)) < 1e-5);
[ok, text, t, y] = ti92OdeData( ...
'[y(2); -y(1)]', '[0 1]', 0, pi / 2, 'RK4', 100);
assert_istrue(ok, text);
assert_isequal(size(y), [101 2]);
assert_istrue(norm(y(end, :) - [1 0]) < 1e-6);
[ok, text] = ti92OdeData('y', '1', 0, 1, 'Unknown', 100);
assert_isfalse(ok);
[ok, text, tg, yg, dt, dy] = ti92DirectionFieldData('y - t', [0 2], [-1 1], 13);
assert_istrue(ok, text);
assert_isequal(size(tg), [13 13]);
assert_isequal(size(yg), [13 13]);
assert_istrue(all(abs(sqrt(dt(:).^2 + dy(:).^2) - 1) < 1e-12));
[ok, text, values] = ti92ManualTableData([], 'x.^2', 2);
assert_istrue(ok, text);
assert_isequal(values, [2 4]);
[ok, text, values] = ti92ManualTableData(values, 'x.^2', -1);
assert_istrue(ok, text);
assert_isequal(values, [-1 1; 2 4]);
[ok, text, values] = ti92ManualTableData(values, 'x.^3', 2);
assert_istrue(ok, text);
assert_isequal(values, [-1 1; 2 8]);
[ok, text] = ti92ManualTableData(values, 'unknown_table_name', 3);
assert_isfalse(ok);
[x, y] = ti92PrepareStatisticsData('[1 2 3]', '[10 20 30]', ...
'[1 2 1]', '[true true false]', 'pair');
assert_isequal(x, [1; 2; 2]);
assert_isequal(y, [10; 20; 20]);
[ok, text, result] = ti92StatisticsCalculate('[1 2 3]', '[10 20 30]', ...
'summary', '[1 2 1]', '[true true false]');
assert_istrue(ok, text);
assert_isequal(result(1), 3);
assert_isapprox(result(2), 50 / 3, 1e-12);
[ok, text, result] = ti92StatisticsCalculate('[1 2 3]', '[2 4 100]', ...
'linear', '[1 2 1]', '[true true false]');
assert_istrue(ok, text);
assert_isapprox(result(1:2), [2; 0], 1e-10);
[ok, text] = ti92StatisticsCalculate('[1 2]', '[3 4]', ...
'summary', '[1 1.5]', '[]');
assert_isfalse(ok);
%=============================================================================
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', 'Summary', '');
assert_istrue(ok, text);
assert_isequal(result(1), 4);
assert_isapprox(result(2), 2.5, 1e-12);
[ok, text, result] = ti92ListCalculate('[3 1 2]', '[]', ...
'Sort descending', '');
assert_istrue(ok, text);
assert_isequal(result, [3 2 1]);
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', ...
'Cumulative sum', '');
assert_istrue(ok, text);
assert_isequal(result, [1 3 6 10]);
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', ...
'Cumulative product', '');
assert_istrue(ok, text);
assert_isequal(result, [1 2 6 24]);
[ok, text, result] = ti92ListCalculate('[1 4 9]', '[]', 'Differences', '');
assert_istrue(ok, text);
assert_isequal(result, [3 5]);
[ok, text, result] = ti92ListCalculate('[10 15 30]', '[]', ...
'Percent change', '');
assert_istrue(ok, text);
assert_isapprox(result, [50 100], 1e-12);
[ok, text, result] = ti92ListCalculate('[3 1 3 2 3 1]', '[]', ...
'Unique counts', '');
assert_istrue(ok, text);
assert_isequal(result, [1 2; 2 1; 3 3]);
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', 'Rotate', '1');
assert_istrue(ok, text);
assert_isequal(result, [4 1 2 3]);
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', ...
'Shift with zeros', '-2');
assert_istrue(ok, text);
assert_isequal(result, [3 4 0 0]);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[4 5 6]', ...
'Dot product', '');
assert_istrue(ok, text);
assert_isequal(result, 32);
[ok, text, result] = ti92ListCalculate('[1 0 0]', '[0 1 0]', ...
'Cross product', '');
assert_istrue(ok, text);
assert_isequal(result, [0 0 1]);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[2 4 6]', ...
'Correlation', '');
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-12);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[10 20 30]', ...
'Linear interpolation', '[1.5 2.5]');
assert_istrue(ok, text);
assert_isapprox(result, [15 25], 1e-12);
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', ...
'Map expression', 'x.^2 + 1');
assert_istrue(ok, text);
assert_isequal(result, [2 5 10 17]);
[ok, text, result] = ti92ListCalculate('[1 2 3 4]', '[]', ...
'Filter expression', 'x > 2');
assert_istrue(ok, text);
assert_isequal(result, [3 4]);
[ok, text, result] = ti92ListCalculate('[1 2 3 4 5]', '[]', ...
'Moving mean', '3');
assert_istrue(ok, text);
assert_isapprox(result, [1.5 2 3 4 4.5], 1e-12);
[ok, text, result] = ti92ListCalculate('[1 20 3 40 5]', '[]', ...
'Moving median', '3');
assert_istrue(ok, text);
assert_isequal(result, [10.5 3 20 5 22.5]);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[]', 'Normalize', '');
assert_istrue(ok, text);
assert_isapprox(mean(result), 0, 1e-12);
assert_isapprox(std(result), 1, 1e-12);
[ok, text, result] = ti92ListCalculate('[10 20 20 40]', '[]', ...
'Rank values', '');
assert_istrue(ok, text);
assert_isequal(result, [1 2.5 2.5 4]);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[3 4 5]', 'Union', '');
assert_istrue(ok, text);
assert_isequal(result, [1 2 3 4 5]);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[3 4 5]', ...
'Intersection', '');
assert_istrue(ok, text);
assert_isequal(result, 3);
[ok, text, result] = ti92ListCalculate('[1 2 3]', '[3 4 5]', ...
'A without B', '');
assert_istrue(ok, text);
assert_isequal(result, [1 2]);
[ok, text, result] = ti92ListCalculate('[1 2]', '[3 4 5]', 'Augment', '');
assert_istrue(ok, text);
assert_isequal(result, [1 2 3 4 5]);
[ok, text] = ti92ListCalculate('[1 2]', '[1 2 3]', 'Dot product', '');
assert_isfalse(ok);
[ok, text] = ti92ListCalculate('[1 2 3]', '[]', 'Filter expression', 'x + 1');
assert_isfalse(ok);
[ok, text] = ti92ListCalculate('[1]', '[]', 'Differences', '');
assert_isfalse(ok);
[ok, text] = ti92ListCalculate('[1 2 3]', '[10 20 30]', ...
'Linear interpolation', '4');
assert_isfalse(ok);
%=============================================================================
lines = ti92SplitLines(['a', sprintf('\n'), 'b']);
assert_isequal(lines, {'a'; 'b'});
%=============================================================================
[ok, text] = ti92SymbolicEvaluate('x^2 - 1', 'factor', 'x', '0');
assert_istrue(ok);
assert_istrue(contains(text, 'x - 1'));
assert_istrue(contains(text, 'x + 1'));
[ok, text] = ti92SymbolicEvaluate('1/(x*(x+1))', 'apart', 'x', '0');
assert_istrue(ok);
assert_istrue(contains(text, '1/x'));
[ok, text] = ti92SymbolicEvaluate('x^2 + 1', 'substitute', 'x', '3');
assert_istrue(ok);
assert_isequal(text, '10');
[ok, text] = ti92SymbolicEvaluate('x', 'summation', 'x', '5');
assert_istrue(ok);
assert_isequal(text, '15');
[ok, text] = ti92SymbolicEvaluate('1/x + 1/(x+1)', 'together', 'x', '0');
assert_istrue(ok, text);
assert_istrue(contains(text, '2*x + 1'));
assert_istrue(contains(text, 'x*(x + 1)'));
[ok, text] = ti92SymbolicEvaluate('(x^2-1)/(x-1)', 'cancel', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, 'x + 1');
[ok, text] = ti92SymbolicEvaluate('1/x + 1/(x+1)', 'numerator', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '2*x + 1');
[ok, text] = ti92SymbolicEvaluate('1/x + 1/(x+1)', 'denominator', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, 'x*(x + 1)');
[ok, text] = ti92SymbolicEvaluate('sin(2*x)', 'trigexpand', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '2*sin(x)*cos(x)');
[ok, text] = ti92SymbolicEvaluate( ...
'sin(x)^2 + cos(x)^2', 'trigsimplify', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '1');
[ok, text] = ti92SymbolicEvaluate('x^2 < 4', 'inequality', 'x', '0');
assert_istrue(ok, text);
assert_istrue(contains(text, '-2 < x'));
assert_istrue(contains(text, 'x < 2'));
[ok, text] = ti92SymbolicEvaluate('3 + 4*I', 'realpart', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '3');
[ok, text] = ti92SymbolicEvaluate('3 + 4*I', 'imagpart', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '4');
[ok, text] = ti92SymbolicEvaluate('x^7 + x', 'degree', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '7');
assert_isequal(ti92SymbolicOperationCommand('Common denominator'), 'together');
assert_isequal(ti92SymbolicOperationCommand('Solve inequality'), 'inequality');
%=============================================================================
[ok, text, values] = ti92GenerateTableData('x.^2', -2, 2, 1);
assert_istrue(ok);
assert_isequal(values(:, 2), [4; 1; 0; 1; 4]);
[ok, text, fitted, residuals, curve] = ti92RegressionFitData( ...
'[1 2 3 4]', '[3 5 7 9]', 'Linear');
assert_istrue(ok);
assert_isapprox(fitted, [3; 5; 7; 9], 1e-12);
assert_istrue(max(abs(residuals)) < 1e-12);
assert_isequal(size(curve), [400 2]);
%=============================================================================
[ok, text, result] = ti92StatisticsCalculate('[1 2 3]', '[2 4 6]', 'linear');
assert_istrue(ok);
assert_isapprox(result(1), 2, 1e-12);
assert_istrue(abs(result(2)) < 1e-12);
assert_isapprox(result(3), 1, 1e-12);
%=============================================================================
[ok, text, result] = ti92StatisticsCalculate('[0 1 2 3]', '[1 4 9 16]', 'quadratic');
assert_istrue(ok);
assert_isapprox(result(1:3), [1; 2; 1], 1e-10);
assert_isapprox(result(4), 1, 1e-12);
[ok, text, result] = ti92StatisticsCalculate('[0 1 2]', '2*exp(0.5*[0 1 2])', 'exponential');
assert_istrue(ok);
assert_isapprox(result(1), 2, 1e-10);
assert_isapprox(result(2), exp(0.5), 1e-10);
[ok, text, result] = ti92StatisticsCalculate('[0 1 2 3]', '[1 8 27 64]', 'cubic');
assert_istrue(ok);
assert_isapprox(result(1:4), [1; 3; 3; 1], 1e-9);
[ok, text, result] = ti92StatisticsCalculate('[1 2 4 8]', '3 + 2*log([1 2 4 8])', 'logarithmic');
assert_istrue(ok);
assert_isapprox(result(1:2), [3; 2], 1e-10);
[ok, text, result] = ti92StatisticsCalculate('[1 2 3 4]', '2*[1 2 3 4].^3', 'power');
assert_istrue(ok);
assert_isapprox(result(1:2), [2; 3], 1e-10);
[ok, text, result] = ti92StatisticsCalculate( ...
'[-2 -1 0 1 2]', 'polyval([1 2 3 4 5],[-2 -1 0 1 2])', 'quartic');
assert_istrue(ok, text);
assert_isapprox(result(1:5), [1; 2; 3; 4; 5], 1e-8);
[ok, text, result] = ti92StatisticsCalculate( ...
'[0 1 2 3 4 5]', '[1 3 5 7 9 11]', 'medianmedian');
assert_istrue(ok, text);
assert_isapprox(result(1:2), [2; 1], 1e-12);
[coefficients, points] = ti92MedianMedianFit( ...
[0 1 2 3 4 5]', [1 3 5 7 9 11]');
assert_isapprox(coefficients, [2; 1], 1e-12);
assert_isequal(size(points), [3 2]);
assert_isequal(ti92RegressionCommandId('QuartReg'), 'quartic');
assert_isequal(ti92RegressionCommandId('LnReg'), 'logarithmic');
assert_isequal(ti92RegressionCommandId('MedMed'), 'medianmedian');
xSin = linspace(0, 2 * pi, 33);
ySin = 2.5 * sin(2 * xSin + 0.4) + 1.25;
options = struct('iterations', 8, 'period', pi);
[ok, text, result] = ti92StatisticsCalculate( ...
mat2str(xSin, 17), mat2str(ySin, 17), 'sinusoidal', '[]', '[]', options);
assert_istrue(ok, text);
assert_istrue(result(end) > 0.999999);
assert_istrue(max(abs(ti92RegressionEvaluate( ...
'sinusoidal', result(1:4), xSin) - ySin)) < 1e-5);
xLogistic = linspace(-4, 4, 25);
yLogistic = 5 ./ (1 + 2 * exp(-0.8 * xLogistic)) + 1;
options = struct('iterations', 16, 'period', []);
[ok, text, result] = ti92StatisticsCalculate( ...
mat2str(xLogistic, 17), mat2str(yLogistic, 17), 'logistic', '[]', '[]', options);
assert_istrue(ok, text);
assert_istrue(result(end) > 0.999999);
assert_istrue(max(abs(ti92RegressionEvaluate( ...
'logistic', result(1:4), xLogistic) - yLogistic)) < 1e-4);
assert_isequal(ti92RegressionCommandId('SinReg'), 'sinusoidal');
assert_isequal(ti92RegressionCommandId('Logistic'), 'logistic');
options = struct('iterations', 17, 'period', pi);
[ok, text] = ti92StatisticsCalculate( ...
mat2str(xSin, 17), mat2str(ySin, 17), 'sinusoidal', '[]', '[]', options);
assert_isfalse(ok);
assert_istrue(contains(text, '1 through 16'));
[ok, text, result] = ti92StatisticsCalculate('[]', '[1 2 3 4]', 'summary');
assert_istrue(ok);
assert_isequal(result(1), 4);
assert_isequal(result(8), 10);
%=============================================================================
[ok, text, root] = ti92SolveNumeric('cos(x) - x', 0.5);
assert_istrue(ok);
assert_isapprox(root, 0.739085133215161, 1e-6);
[ok, text, rootsFound] = ti92FindRoots('sin(x)', -7, 7);
assert_istrue(ok);
assert_istrue(any(abs(rootsFound) < 1e-8));
assert_istrue(any(abs(rootsFound - pi) < 1e-6));
[ok, text] = ti92SolveSystem('x+y=3; x-y=1', 'x,y', '1,1');
assert_istrue(ok);
assert_istrue(contains(text, 'x = 2.00000000000000'));
assert_istrue(contains(text, 'y = 1.00000000000000'));
[ok, text] = ti92SolveSystemExact('x+y=3; x-y=1', 'x,y');
assert_istrue(ok);
assert_istrue(contains(text, 'x: 2'));
assert_istrue(contains(text, 'y: 1'));
%=============================================================================
[ok, text, value] = ti92BaseCalculate(255, 15, 'and');
assert_istrue(ok);
assert_isequal(value, 15);
assert_istrue(contains(text, 'HEX'));
[ok, text, value] = ti92BaseCalculate(15, 0, 'not', 8);
assert_istrue(ok);
assert_isequal(value, 240);
[ok, text, value] = ti92BaseCalculate(3, 2, 'shiftleft', 8);
assert_istrue(ok);
assert_isequal(value, 12);
%=============================================================================
[ok, text, result] = ti92NumberTheoryCalculate('84', '30', 'gcd');
assert_istrue(ok);
assert_isequal(result, 6);
[ok, text, result] = ti92NumberTheoryCalculate('84', '30', 'lcm');
assert_istrue(ok);
assert_isequal(result, 420);
[ok, text, result] = ti92NumberTheoryCalculate('84', '0', 'factor');
assert_istrue(ok);
assert_isequal(result, [2 2 3 7]);
[ok, text, result] = ti92NumberTheoryCalculate('10', '3', 'nchoosek');
assert_istrue(ok);
assert_isequal(result, 120);
[ok, text, result] = ti92NumberTheoryCalculate('10', '3', 'permutations');
assert_istrue(ok);
assert_isequal(result, 720);
[ok, text, result] = ti92NumberTheoryCalculate('12', '0', 'divisors');
assert_istrue(ok);
assert_isequal(result, [1 2 3 4 6 12]);
[ok, text, result] = ti92NumberTheoryCalculate('100', '0', 'nextprime');
assert_istrue(ok);
assert_isequal(result, 101);
[ok, text, result] = ti92NumberTheoryCalculate('36', '0', 'totient');
assert_istrue(ok);
assert_isequal(result, 12);
%=============================================================================
[ok, text, point] = ti92GraphAnalyzeData('x.^2 - 1', -2, 2, 'zero');
assert_istrue(ok);
assert_istrue(abs(point(2)) < 1e-10);
assert_isapprox(abs(point(1)), 1, 1e-10);
[ok, text, point] = ti92GraphAnalyzeData('(x - 0.3).^2', -1, 1, 'zero');
assert_istrue(ok, text);
assert_isapprox(point(1), 0.3, 1e-6);
assert_istrue(abs(point(2)) < 1e-10);
[ok, text, point] = ti92GraphAnalyzeData('(x - 0.5).^2', -2, 2, 'minimum');
assert_istrue(ok);
assert_isapprox(point, [0.5 0], 1e-8);
[ok, text, point] = ti92GraphAnalyzeData('3 - (x - 0.25).^2', -2, 2, 'maximum');
assert_istrue(ok, text);
assert_isapprox(point, [0.25 3], 1e-8);
[ok, text, point] = ti92GraphAnalyzeData('x.^3', -2, 2, 'inflection');
assert_istrue(ok, text);
assert_istrue(all(abs(point) < 1e-6));
[ok, text, point] = ti92GraphAnalyzeData('x.^2', -2, 2, 'inflection');
assert_isfalse(ok);
assert_istrue(isempty(point));
%=============================================================================
[ok, text, result] = ti92ConvertUnits(1, 'm', 'ft');
assert_istrue(ok);
assert_isapprox(result, 3.28083989501312, 1e-12);
[ok, text, result] = ti92ConvertUnits(32, 'F', 'C');
assert_istrue(ok);
assert_istrue(abs(result) < 1e-12);
[ok, text, result] = ti92ConvertUnits(100, 'km/h', 'm/s');
assert_istrue(ok);
assert_isapprox(result, 27.7777777777778, 1e-12);
[ok, text, result] = ti92ConvertUnits(1, 'kWh', 'J');
assert_istrue(ok);
assert_isequal(result, 3600000);
[units, categories, scales, offsets] = ti92UnitCatalog();
assert_istrue(numel(units) >= 175);
assert_isequal(numel(unique(units)), numel(units));
assert_isequal(numel(units), numel(categories));
assert_isequal(numel(units), numel(scales));
assert_isequal(numel(units), numel(offsets));
assert_istrue(numel(ti92UnitCategoryItems(categories)) >= 25);
[ok, text, result] = ti92ConvertUnits(1, 'lbf', 'N');
assert_istrue(ok, text);
assert_isapprox(result, 4.4482216152605, 1e-12);
[ok, text, result] = ti92ConvertUnits(60, 'L/min', 'L/s');
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-12);
[ok, text, result] = ti92ConvertUnits(1, 'Ah', 'coulomb');
assert_istrue(ok, text);
assert_isequal(result, 3600);
[ok, text, result] = ti92ConvertUnits(491.67, 'R', 'F');
assert_istrue(ok, text);
assert_isapprox(result, 32, 1e-10);
[ok, text, result] = ti92ConvertUnits(1, 'eV', 'J');
assert_istrue(ok, text);
assert_isapprox(result, 1.602176634e-19, 1e-30);
[ok, text, result] = ti92ConvertUnits(1, 'N', 'J');
assert_isfalse(ok);
assert_istrue(isempty(result));
[value, unit] = ti92ConstantValue('Speed of light');
assert_isequal(value, 299792458);
assert_isequal(unit, 'm/s');
[value, unit] = ti92ConstantValue('Fine-structure constant');
assert_isapprox(value, 7.2973525643e-3, 1e-14);
assert_isequal(unit, '1');
[names, values, units] = ti92ConstantCatalog();
assert_isequal(numel(names), 24);
assert_isequal(numel(values), numel(units));
%=============================================================================
[result, text] = ti92MatrixCalculate([2 0; 0 4], [4; 8], 'solve');
assert_isequal(result, [2; 2]);
[result, text] = ti92MatrixCalculate([1 2; 3 4], [], 'lu');
assert_isequal(numel(result), 3);
assert_istrue(contains(text, 'L:'));
[result, text] = ti92MatrixCalculate([1 0; 0 0], [], 'pinv');
assert_isequal(result, [1 0; 0 0]);
[result, text] = ti92MatrixCalculate([2 0; 0 1], [], 'cond');
assert_isapprox(result, 2, 1e-12);
[result, text] = ti92MatrixCalculate([1 1], [], 'null');
assert_isapprox(abs(result(1)), abs(result(2)), 1e-12);
[result, text] = ti92MatrixCalculate([4 2; 2 3], [], 'chol');
assert_isapprox(result' * result, [4 2; 2 3], 1e-12);
%=============================================================================
[ok, text, result] = ti92GeometryCalculate('[0 0]', '[3 4]', 'distance');
assert_istrue(ok);
assert_isequal(result, 5);
[ok, text, result] = ti92GeometryCalculate('[0 0]', '[3 4]', 'midpoint');
assert_istrue(ok);
assert_isequal(result, [1.5 2]);
[ok, text, result] = ti92GeometryCalculate('[0 0]', '[3 4]', 'slope');
assert_istrue(ok);
assert_isequal(result, 4 / 3);
[ok, text, result] = ti92GeometryCalculate('[0 0]', '[2 0]', 'bisector');
assert_istrue(ok);
assert_isequal(result, [2 0 -2]);
objects = struct('type', {}, 'a', {}, 'b', {}, 'parameter', {});
[ok, text, objects] = ti92GeometryAddObject( ...
objects, 'Segment AB', '[0 0]', '[3 4]', 90);
assert_istrue(ok, text);
[ok, text, objects] = ti92GeometryAddObject( ...
objects, 'Circle A through B', '[1 1]', '[4 1]', 90);
assert_istrue(ok, text);
[ok, text, objects] = ti92GeometryAddObject( ...
objects, 'Rotate A around B', '[1 0]', '[0 0]', 90);
assert_istrue(ok, text);
[ok, text, objects] = ti92GeometryAddObject( ...
objects, 'Ellipse center A radii B', '[1 2]', '[3 4]', 0);
assert_istrue(ok, text);
assert_isequal(ti92GeometryObjectItems(objects), ...
{'1: Segment AB', '2: Circle A through B', ...
'3: Rotate A around B', '4: Ellipse center A radii B'});
curves = ti92GeometryObjectCurves(objects);
assert_isequal(curves{1}, [0 0; 3 4]);
assert_isapprox(curves{2}(1, :), [4 1], 1e-12);
assert_isapprox(curves{3}(3, :), [0 1], 1e-12);
assert_isapprox(curves{4}(1, :), [4 2], 1e-12);
[ok, text] = ti92GeometryAddObject( ...
objects, 'Circle A through B', '[1 1]', '[1 1]', 0);
assert_isfalse(ok);
[ok, text] = ti92GeometryAddObject( ...
objects, 'Ellipse center A radii B', '[0 0]', '[-1 2]', 0);
assert_isfalse(ok);
%=============================================================================
[ok, text, point] = ti92GraphMeasureData('x.^2', -2, 2, 1, 'derivative');
assert_istrue(ok);
assert_isapprox(point(2), 2, 1e-9);
[ok, text, point] = ti92GraphMeasureData('sin(x)', 0, pi, pi, 'integral');
assert_istrue(ok, text);
assert_isapprox(point, [pi 2], 1e-10);
[ok, text, point] = ti92GraphMeasureData('x; 2-x', -2, 2, 0.5, 'intersection');
assert_istrue(ok);
assert_isapprox(point, [1 1], 1e-8);
[ok, text, point] = ti92GraphMeasureData('x.^2', -2, 2, 1, 'tangent');
assert_istrue(ok, text);
assert_isapprox(point, [1 1 2], 1e-9);
%=============================================================================
[ok, text, result] = ti92VectorComplexCalculate( ...
'[3 4]', '[0 0]', 'Norm A', 0, 'RAD');
assert_istrue(ok, text);
assert_isequal(result, 5);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[1 2 3]', '[4 5 6]', 'Dot A B', 0, 'RAD');
assert_istrue(ok, text);
assert_isequal(result, 32);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[1 2 3]', '[4 5 6]', 'Cross A B', 0, 'RAD');
assert_istrue(ok, text);
assert_isequal(result, [-3 6 -3]);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[1 0]', '[0 1]', 'Angle A B', 0, 'DEG');
assert_istrue(ok, text);
assert_isapprox(result, 90, 1e-12);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[2 2]', '[1 0]', 'Project A on B', 0, 'RAD');
assert_istrue(ok, text);
assert_isequal(result, [2 0]);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[2 2]', '[1 0]', 'Reject A from B', 0, 'RAD');
assert_istrue(ok, text);
assert_isequal(result, [0 2]);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[1 2]', '[3 4]', 'Outer product', 0, 'RAD');
assert_istrue(ok, text);
assert_isequal(result, [3 4; 6 8]);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[1 0]', '[0 0]', 'Rotate 2D A', 90, 'DEG');
assert_istrue(ok, text);
assert_istrue(max(abs(result - [0 1])) < 1e-12);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[1 0 0]', '[0 0 1]', 'Rotate 3D A around B', 90, 'DEG');
assert_istrue(ok, text);
assert_istrue(max(abs(result - [0 1 0])) < 1e-12);
[ok, text, spherical] = ti92VectorComplexCalculate( ...
'[1 1 1]', '[]', 'Cartesian to spherical', 0, 'DEG');
assert_istrue(ok, text);
[ok, text, result] = ti92VectorComplexCalculate( ...
mat2str(spherical, 16), '[]', 'Spherical to Cartesian', 0, 'DEG');
assert_istrue(ok, text);
assert_istrue(max(abs(result - [1 1 1])) < 1e-12);
[ok, text, result] = ti92VectorComplexCalculate( ...
'1i', '[]', 'Complex phase', 0, 'DEG');
assert_istrue(ok, text);
assert_isapprox(result, 90, 1e-12);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[2 90]', '[]', 'Complex from polar', 0, 'DEG');
assert_istrue(ok, text);
assert_istrue(abs(result - 2i) < 1e-12);
[ok, text, result] = ti92VectorComplexCalculate( ...
'-1', '[]', 'Complex roots', 2, 'RAD');
assert_istrue(ok, text);
assert_isequal(numel(result), 2);
assert_istrue(max(abs(result .^ 2 + 1)) < 1e-12);
[ok, text, result] = ti92VectorComplexCalculate( ...
'[0 0]', '[]', 'Normalize A', 0, 'RAD');
assert_isfalse(ok);
assert_istrue(isempty(result));
%=============================================================================
[ok, text, result] = ti92CalculusCalculate('x.^3', 'x', 2, 0, 1, 'derivative');
assert_istrue(ok);
assert_isapprox(result, 12, 1e-6);
[ok, text, result] = ti92CalculusCalculate('sin(x)', 'x', 0, 0, pi, 'integral');
assert_istrue(ok);
assert_isapprox(result, 2, 1e-9);
[ok, text, result] = ti92CalculusCalculate('x.^2 - 2', 'x', 1, 0, 2, 'root');
assert_istrue(ok);
assert_isapprox(result, sqrt(2), 1e-6);
[ok, text, result] = ti92CalculusCalculate('(x - 2).^2', 'x', 0, -1, 5, 'minimum');
assert_istrue(ok);
assert_isapprox(result, [2 0], 1e-7);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 1, 4, 'sum');
assert_istrue(ok);
assert_isequal(result, 10);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 1, 4, 'product');
assert_istrue(ok);
assert_isequal(result, 24);
[ok, text, result] = ti92CalculusCalculate('sin(x)./x', 'x', 0, 0, 1, 'rightlimit');
assert_istrue(ok);
assert_isapprox(result, 1, 1e-8);
[ok, text, result] = ti92CalculusCalculate('x', 'x', 0, 0, 1, 'arclength');
assert_istrue(ok);
assert_isapprox(result, sqrt(2), 1e-6);
%=============================================================================
[ok, text, result] = ti92FinanceCalculate(1000, 0, 0, 10, 0, 'payment');
assert_istrue(ok);
assert_isequal(result, -100);
[ok, text, result] = ti92FinanceCalculate(0, 1000, 0, 10, -100, 'present');
assert_istrue(ok);
assert_istrue(abs(result) < 1e-12);
[ok, text, result] = ti92FinanceCalculate(1000, 0, 0, 1, -100, 'periods');
assert_istrue(ok);
assert_isequal(result, 10);
[ok, text, result] = ti92FinanceCalculate(1000, 0, 0, 10, -100, 'amortization');
assert_istrue(ok);
assert_isequal(size(result), [10 5]);
assert_isequal(result(end, 5), 0);
assert_istrue(contains(text, 'principal'));
[ok, text, result] = ti92FinanceCalculate(1000, 0, 12, 12, 0, 'payment', 12, 'End');
assert_istrue(ok);
assert_isapprox(result, -88.8487886783417, 1e-12);
[ok, text, beginningPayment] = ti92FinanceCalculate( ...
1000, 0, 12, 12, 0, 'payment', 12, 'Beginning');
assert_istrue(ok);
assert_isapprox(beginningPayment, result / 1.01, 1e-12);
[ok, text, schedule] = ti92FinanceCalculate( ...
1000, 0, 12, 12, beginningPayment, 'amortization', 12, 'Beginning');
assert_istrue(ok);
assert_isequal(schedule(1, 3), 0);
assert_istrue(schedule(end, 5) < 1e-10);
[ok, text, result, schedule] = ti92CashFlowCalculate( ...
'[-1000 400 400 400]', 10, 1, 'npv');
assert_istrue(ok, text);
assert_isapprox(result, -5.259203606311, 1e-9);
assert_isequal(size(schedule), [4 5]);
[ok, text, irr, schedule] = ti92CashFlowCalculate( ...
'[-1000 400 400 400]', 10, 1, 'irr');
assert_istrue(ok, text);
assert_istrue(irr > 9 && irr < 10);
assert_istrue(abs(schedule(end, 5)) < 1e-8);
[ok, text, annualIrr] = ti92CashFlowCalculate( ...
'[-1000 1100]', 10, 12, 'irr');
assert_istrue(ok, text);
assert_isapprox(annualIrr, 120, 1e-9);
[ok, text] = ti92CashFlowCalculate('[100 100]', 10, 1, 'irr');
assert_isfalse(ok);
[ok, text, payback] = ti92CashFlowCalculate( ...
'[-1000 400 400 400]', 0, 1, 'payback');
assert_istrue(ok, text);
assert_isapprox(payback, 2.5, 1e-12);
[ok, text, payback] = ti92CashFlowCalculate( ...
'[-1000 100 100]', 0, 1, 'payback');
assert_isfalse(ok);
[ok, text, result] = ti92ProbabilityCalculate('Normal CDF', 0, 0, 1);
assert_istrue(ok);
assert_isapprox(result, 0.5, 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('Normal Inverse', 0.5, 0, 1);
assert_istrue(ok);
assert_istrue(abs(result) < 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('Student t CDF', 0, 10, 0);
assert_istrue(ok);
assert_isapprox(result, 0.5, 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('Exponential PDF', 0, 2, 0);
assert_istrue(ok);
assert_isapprox(result, 0.5, 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('F CDF', 1, 5, 5);
assert_istrue(ok);
assert_isapprox(result, 0.5, 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('Geometric CDF', 2, 0.25, 0);
assert_istrue(ok);
assert_isapprox(result, 0.578125, 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('Uniform Inverse', 0.25, 2, 10);
assert_istrue(ok);
assert_isapprox(result, 4, 1e-12);
[ok, text, result] = ti92ProbabilityCalculate('Beta PDF', 0.5, 2, 2);
assert_istrue(ok);
assert_isapprox(result, 1.5, 1e-12);
[ok, text, x, y, discrete] = ti92ProbabilityPlotData('Normal PDF', 0, 1);
assert_istrue(ok);
assert_isfalse(discrete);
assert_isequal(numel(x), 500);
assert_isequal(numel(y), 500);
assert_istrue(max(y) > 0.39);
[ok, text, x, y, discrete] = ti92ProbabilityPlotData('Binomial CDF', 10, 0.5);
assert_istrue(ok);
assert_istrue(discrete);
assert_istrue(all(x == fix(x)));
assert_istrue(y(end) > 0.99);
[ok, text, p, quantile, discrete] = ti92ProbabilityPlotData('Normal Inverse', 0, 1);
assert_istrue(ok);
assert_isfalse(discrete);
assert_isequal(numel(p), 500);
assert_istrue(all(diff(quantile) > 0));
distributionNames = {'Normal', 'Binomial', 'Poisson', 'Student t', 'Chi-square', ...
'Exponential', 'F', 'Gamma', 'Beta', 'Lognormal', 'Weibull', 'Geometric', ...
'Negative binomial', 'Uniform', 'Discrete uniform', 'Rayleigh', 'Extreme value'};
distributionX = [0 5 3 0 2 1 1 2 0.5 1 1 2 3 0.5 5 1 0];
distributionP1 = [0 10 3 10 5 2 5 2 2 0 2 0.25 5 0 10 2 0];
distributionP2 = [1 0.5 0 0 0 0 7 3 3 1 3 0 0.4 1 0 0 1];
for distributionIndex = 1:numel(distributionNames)
  for operation = {'PDF', 'CDF', 'Inverse'}
    argument = distributionX(distributionIndex);
    if strcmp(operation{1}, 'Inverse')
      argument = 0.5;
    end
    [ok, text] = ti92ProbabilityCalculate( ...
    [distributionNames{distributionIndex}, ' ', operation{1}], argument, ...
    distributionP1(distributionIndex), distributionP2(distributionIndex));
    assert_istrue(ok, text);
  end
  [ok, text, x, y] = ti92ProbabilityPlotData( ...
  [distributionNames{distributionIndex}, ' PDF'], ...
  distributionP1(distributionIndex), distributionP2(distributionIndex));
  assert_istrue(ok, text);
  assert_isequal(numel(x), numel(y));
  [ok, text, sample] = ti92ProbabilitySample( ...
  [distributionNames{distributionIndex}, ' PDF'], 7, ...
  distributionP1(distributionIndex), distributionP2(distributionIndex));
  assert_istrue(ok, text);
  assert_isequal(size(sample), [7 1]);
  assert_istrue(all(isfinite(sample)));
end
[ok, text, sample] = ti92ProbabilitySample('Normal PDF', 0, 0, 1);
assert_isfalse(ok);
assert_istrue(isempty(sample));
%=============================================================================
[ok, text, result] = ti92InferenceCalculate('[2 4 5 6 9]', '4', 'One-sample t', 0.05);
assert_istrue(ok);
assert_isapprox(result(2), 0.358456344622964, 1e-12);
[ok, text, result] = ti92InferenceCalculate('[1 2 3 4]', '[2 3 4 5]', 'Two-sample t', 0.05);
assert_istrue(ok);
assert_istrue(result(2) > 0.2);
[ok, text, result] = ti92InferenceCalculate('[4 6 7 9 10]', '[3 5 7 7 8]', 'Paired t', 0.05);
assert_istrue(ok);
assert_isequal(result(1), 1);
[ok, text, result] = ti92InferenceCalculate('[1 2 4 5 7]', '[2 3 5 8 11]', 'Correlation', 0.05);
assert_istrue(ok);
assert_isequal(result(1), 1);
[ok, text, result] = ti92InferenceCalculate('[1 2 3 5 6 7]', '[1 1 1 2 2 2]', 'One-way ANOVA', 0.05);
assert_istrue(ok);
assert_isequal(result(1), 1);
[ok, text, result] = ti92InferenceCalculate( ...
'[10 12 11 9 8]', '0', 'One-sample z', 0.05, '[10 2]');
assert_istrue(ok, text);
assert_isapprox(result(2), 1, 1e-12);
assert_isapprox(result(5), 0, 1e-12);
[ok, text, result] = ti92InferenceCalculate( ...
'[4 5 6]', '[1 2 3]', 'Two-sample z', 0.05, '[2 2]');
assert_istrue(ok, text);
assert_isapprox(result(5), 3 / sqrt(8 / 3), 1e-12);
[ok, text, result] = ti92InferenceCalculate( ...
'[60 100]', '0', 'One-proportion z', 0.05, '0.5');
assert_istrue(ok, text);
assert_isapprox(result(5), 2, 1e-12);
assert_isapprox(result(6), 0.6, 1e-12);
[ok, text, result] = ti92InferenceCalculate( ...
'[60 100]', '[45 100]', 'Two-proportion z', 0.05);
assert_istrue(ok, text);
assert_isequal(numel(result), 7);
assert_istrue(result(2) < 0.05);
[ok, text, result] = ti92InferenceCalculate( ...
'[1 2 3 4 5]', '0', 'Mean t interval', 0.05);
assert_istrue(ok, text);
assert_isapprox(result(3), 3, 1e-12);
assert_isequal(result(5), 4);
[ok, text, result] = ti92InferenceCalculate( ...
'[20 30 50]', '[25 25 50]', 'Chi-square GOF', 0.05);
assert_istrue(ok, text);
assert_isapprox(result(3), 2, 1e-12);
assert_isequal(result(4), 2);
[ok, text, result] = ti92InferenceCalculate( ...
'[20 10; 10 20]', '0', 'Chi-square independence', 0.05);
assert_istrue(ok, text);
assert_isapprox(result(3), 20 / 3, 1e-12);
assert_isequal(result(4), 1);
[ok, text, result] = ti92InferenceCalculate( ...
'[10 20]', '[5 5]', 'Chi-square GOF', 0.05);
assert_isfalse(ok);
assert_istrue(isempty(result));
%=============================================================================
program = ['0 -> total', sprintf('\n'), 'For i,1,5', sprintf('\n'), ...
'total + i -> total', sprintf('\n'), 'EndFor', sprintf('\n'), 'Disp total'];
translated = ti92TranslateTiBasic(program);
assert_istrue(contains(translated, 'for i = 1:5'));
[ok, output] = ti92ExecuteProgram(program, 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(output, '15'));
evalin('base', 'clear(''total'', ''i'')');
%=============================================================================
interactiveProgram = ['Prompt x,y', sprintf('\n'), 'Disp "sum",x+y'];
[ok, output] = ti92ExecuteProgram(interactiveProgram, 'TI-BASIC', 'x=5; y=2');
assert_istrue(ok);
assert_istrue(contains(output, 'sum'));
assert_istrue(contains(output, '7'));
listProgram = ['{1,2,3} -> values', sprintf('\n'), 'Disp values'];
[ok, output] = ti92ExecuteProgram(listProgram, 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(output, '1'));
indexedProgram = ['{1,2,3} -> values', sprintf('\n'), ...
'10 -> values[2]', sprintf('\n'), 'Disp values[2]'];
[ok, output, translated] = ti92ExecuteProgram(indexedProgram, 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(translated, 'values(2)'));
assert_istrue(contains(output, '10'));
tryProgram = ['Try', sprintf('\n'), 'missing_ti92_program_call()', sprintf('\n'), ...
'Else', sprintf('\n'), 'Disp "caught"', sprintf('\n'), 'EndTry'];
[ok, output, translated] = ti92ExecuteProgram(tryProgram, 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(translated, 'catch'));
assert_istrue(contains(output, 'caught'));
returnProgram = ['Return 42', sprintf('\n'), 'Disp 99'];
[ok, output] = ti92ExecuteProgram(returnProgram, 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(output, '42'));
assert_isfalse(contains(output, '99'));
logicProgram = ['If 1 AnD NoT 0 Then', sprintf('\n'), ...
'Output 1,1,"logic"', sprintf('\n'), 'EndIf'];
[ok, output] = ti92ExecuteProgram(logicProgram, 'TI-BASIC');
assert_istrue(ok);
assert_istrue(contains(output, 'logic'));
listToolsProgram = ['newList(4) -> values', sprintf('\n'), ...
'Fill 3,values', sprintf('\n'), '10 -> values[2]', sprintf('\n'), ...
'SortD values', sprintf('\n'), ...
'Disp dim(values),product(values),cumSum(values),deltaList(values)'];
[ok, output, translated] = ti92ExecuteProgram(listToolsProgram, 'TI-BASIC');
assert_istrue(ok, output);
assert_istrue(contains(translated, 'ti92NewList'));
assert_istrue(contains(translated, 'calculator.Sort(''descend'', values)'));
assert_istrue(contains(output, '270'));
assert_isequal(ti92BasicDim(magic(3)), [3 3]);
assert_isequal(size(ti92RandMatrix(2, 3)), [2 3]);
assert_isapprox(ti92FractionalPart(-2.75), -0.75, 1e-12);
assert_checkerror('ti92NewList(2.5)', 'List size must be a nonnegative integer.');
assert_checkerror('ti92RandMatrix(2, -1)', ...
'Matrix dimensions must be nonnegative integers.');
[ok, output] = ti92ExecuteProgram('If 1 Then', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(output, 'Unclosed if block'));
[ok, output] = ti92ExecuteProgram('EndWhile', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(output, 'Unexpected block statement'));
evalin('base', 'clear(''x'', ''y'', ''values'')');
%=============================================================================
assignin('base', 'ti92_workspace_probe', 7);
names = ti92WorkspaceVariableNames();
assert_istrue(any(strcmp(names, 'ti92_workspace_probe')));
evalin('base', 'clear(''ti92_workspace_probe'')');
%=============================================================================
[ok, text, data] = ti92ApplyDataFormula([(1:4)' zeros(4, 1)], 2, 'c1.^2');
assert_istrue(ok);
assert_isequal(text, 'Updated c2');
assert_isequal(data(:, 2), [1; 4; 9; 16]);
[ok, text, data] = ti92ApplyDataFormula(zeros(3, 1), 3, 'row + 10');
assert_istrue(ok);
assert_isequal(size(data), [3 3]);
assert_isequal(data(:, 3), [11; 12; 13]);
%=============================================================================
