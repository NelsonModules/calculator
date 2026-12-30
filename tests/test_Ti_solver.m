%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, result] = ti92SolverCalculate('cos(x)-x', 'x', '0.5', -10, 10, ...
'Root near guess', 20);
assert_istrue(ok, text);
assert_isapprox(result, 0.739085133215161, 1e-8);
[ok, text, result] = ti92SolverCalculate('x^2=2', 'x', '1', 0, 2, ...
'Root in interval', 20);
assert_istrue(ok, text);
assert_isapprox(result, sqrt(2), 1e-8);
[ok, text, result] = ti92SolverCalculate('sin(x)', 'x', '0', -pi, pi, ...
'All roots in range', 401);
assert_istrue(ok, text);
assert_istrue(any(abs(result) < 1e-8));
%=============================================================================
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', '1', 0, 2, ...
'Newton iterations', 6);
assert_istrue(ok, text);
assert_isequal(size(result), [7 3]);
assert_isapprox(result(end, 2), sqrt(2), 1e-8);
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', '0,2', 0, 2, ...
'Secant iterations', 8);
assert_istrue(ok, text);
assert_isapprox(result(end, 2), sqrt(2), 1e-6);
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', '1', 0, 2, ...
'Bisection iterations', 30);
assert_istrue(ok, text);
assert_istrue(abs(result(end, 3)) < 1e-8);
[ok, text, result] = ti92SolverCalculate('cos(x)', 'x', '0.5', 0, 1, ...
'Fixed-point iterations', 50);
assert_istrue(ok, text);
assert_isapprox(result(end, 2), 0.739085133215161, 1e-8);
%=============================================================================
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', '1', 0, 2, ...
'Residual at guess', 20);
assert_istrue(ok, text);
assert_isequal(result, -1);
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', num2str(sqrt(2), 17), ...
0, 2, 'Verify candidate', 20);
assert_istrue(ok, text);
assert_istrue(result.isRoot);
[ok, text, result] = ti92SolverCalculate('(x-1)^3', 'x', '1.2', 0, 2, ...
'Root multiplicity', 20);
assert_istrue(ok, text);
assert_isequal(result.multiplicity, 3);
[ok, text, result] = ti92SolverCalculate('x^2-1', 'x', '0', -2, 2, ...
'Bracket scan', 101);
assert_istrue(ok, text);
assert_istrue(size(result, 1) >= 2);
[ok, text, minimumResult] = ti92SolverCalculate('(x-2)^2+1', 'x', '0', -5, 5, ...
'Minimum in range', 20);
assert_istrue(ok, text);
assert_isapprox(minimumResult, [2 1], 1e-6);
[ok, text, maximumResult] = ti92SolverCalculate('-(x-2)^2+3', 'x', '0', -5, 5, ...
'Maximum in range', 20);
assert_istrue(ok, text);
assert_isapprox(maximumResult, [2 3], 1e-6);
[ok, text, result] = ti92SolverCalculate('x^2;2*x', 'x', '1.5', -1, 3, ...
'Intersection', 20);
assert_istrue(ok, text);
assert_isapprox(result, 2, 1e-8);
%=============================================================================
[ok, text, result] = ti92SolverCalculate('[1 -3 2]', 'x', '0', -10, 10, ...
'Polynomial roots', 20);
assert_istrue(ok, text);
assert_isapprox(sort(result), [1; 2], 1e-10);
[ok, text, result] = ti92SolverCalculate('[1 0 0 -1]', 'x', '0', -10, 10, ...
'Real polynomial roots', 20);
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-10);
%=============================================================================
equations = 'x+y=3; x-y=1';
[ok, text, result] = ti92SolverCalculate(equations, 'x,y', '1,1', -10, 10, ...
'Numeric system', 20);
assert_istrue(ok, text);
assert_isapprox(result, [2 1], 1e-10);
[ok, text, result] = ti92SolverCalculate(equations, 'x,y', '1,1', -10, 10, ...
'System Newton table', 20);
assert_istrue(ok, text);
assert_istrue(result(end, 2) < 1e-10);
[ok, text, exactSystem] = ti92SolverCalculate(equations, 'x,y', '1,1', -10, 10, ...
'Exact system', 20);
assert_istrue(ok, text);
assert_istrue(contains(exactSystem, 'x: 2'));
[ok, text, result] = ti92SolverCalculate(equations, 'x,y', '2,1', -10, 10, ...
'System residual', 20);
assert_istrue(ok, text);
assert_isapprox(result, [0; 0], 1e-12);
[ok, text, result] = ti92SolverCalculate(equations, 'x,y', '2,1', -10, 10, ...
'System Jacobian', 20);
assert_istrue(ok, text);
assert_isapprox(result, [1 1; 1 -1], 1e-8);
[ok, text, result] = ti92SolverCalculate(equations, 'x,y', '2,1', -10, 10, ...
'Jacobian condition', 20);
assert_istrue(ok, text);
assert_isapprox(result, 1, 1e-8);
%=============================================================================
[ok, text, exactScalar] = ti92SolverCalculate('x^2=2', 'x', '1', -10, 10, ...
'Exact scalar equation', 20);
assert_istrue(ok, text);
assert_istrue(~isempty(exactScalar));
[ok, text, inequality] = ti92SolverCalculate('x^2 < 4', 'x', '1', -10, 10, ...
'Solve inequality', 20);
assert_istrue(ok, text);
assert_istrue(~isempty(inequality));
%=============================================================================
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', '1', 2, 0, ...
'Root in interval', 20);
assert_isfalse(ok);
assert_istrue(isempty(result));
[ok, text, result] = ti92SolverCalculate(equations, 'x,y', '1', -10, 10, ...
'Numeric system', 20);
assert_isfalse(ok);
assert_istrue(isempty(result));
[ok, text, result] = ti92SolverCalculate('x^2-2', 'x', '1', 0, 2, ...
'Newton iterations', 0);
assert_isfalse(ok);
assert_istrue(isempty(result));
%=============================================================================
