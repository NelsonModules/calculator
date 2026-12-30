%=============================================================================
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, result] = ti92PolynomialCalculate('[1 -3 2]', '[]', 'Roots A', 0);
assert_istrue(ok, text);
assert_isapprox(sort(result), [1; 2], 1e-12);
[ok, text, result] = ti92PolynomialCalculate('[1 0 1]', '[]', 'Real roots A', 0);
assert_istrue(ok, text);
assert_istrue(isempty(result));
[ok, text, result] = ti92PolynomialCalculate('[1 -3 2]', '[]', 'Evaluate A at x', 4);
assert_istrue(ok, text);
assert_isequal(result, 6);
[ok, text, result] = ti92PolynomialCalculate('[1 -3 2]', '[]', 'Derivative A', 0);
assert_istrue(ok, text);
assert_isequal(result, [2 -3]);
[ok, text, result] = ti92PolynomialCalculate('[1 -3 2]', '[]', 'Integral A', 5);
assert_istrue(ok, text);
assert_isapprox(result, [1/3 -3/2 2 5], 1e-12);
[ok, text, result] = ti92PolynomialCalculate('[1 2]', '[1 0 3]', 'Add A B', 0);
assert_istrue(ok, text);
assert_isequal(result, [1 1 5]);
[ok, text, result] = ti92PolynomialCalculate('[1 2]', '[1 0 3]', 'Subtract A B', 0);
assert_istrue(ok, text);
assert_isequal(result, [-1 1 -1]);
[ok, text, result] = ti92PolynomialCalculate('[1 1]', '[1 -1]', 'Multiply A B', 0);
assert_istrue(ok, text);
assert_isequal(result, [1 0 -1]);
[ok, text, result] = ti92PolynomialCalculate('[1 0 -1]', '[1 -1]', 'Divide A by B', 0);
assert_istrue(ok, text);
assert_isequal(result.quotient, [1 1]);
assert_isequal(result.remainder, 0);
[ok, text, result] = ti92PolynomialCalculate('[1 0 1]', '[1 1]', 'Compose A with B', 0);
assert_istrue(ok, text);
assert_isequal(result, [1 2 2]);
[ok, text, result] = ti92PolynomialCalculate('[1 2]', '[]', 'From roots A', 0);
assert_istrue(ok, text);
assert_isequal(result, [1 -3 2]);
[ok, text, result] = ti92PolynomialCalculate('[1 -3 2]', '[]', 'Companion matrix A', 0);
assert_istrue(ok, text);
assert_isequal(result, [3 -2; 1 0]);
[ok, text, result] = ti92PolynomialCalculate('[1 0; 0 2]', '[]', ...
'Characteristic polynomial A', 0);
assert_istrue(ok, text);
assert_isequal(result, [1 -3 2]);
[ok, text, result] = ti92PolynomialCalculate('[0 1 2 3]', '[1 4 9 16]', ...
'Fit samples A B', 2);
assert_istrue(ok, text);
assert_istrue(max(abs(result - [1 2 1])) < 1e-10);
[ok, text, result] = ti92PolynomialCalculate('[-1 0 1]', '[1 0 1]', ...
'Interpolate samples A B', 0);
assert_istrue(ok, text);
assert_istrue(max(abs(result - [1 0 0])) < 1e-12);
[ok, text, result] = ti92PolynomialCalculate('[1 0 -2]', '[]', ...
'Newton root near x', 1);
assert_istrue(ok, text);
assert_isapprox(result, sqrt(2), 1e-10);
[ok, text, result] = ti92PolynomialCalculate('[1 0 -3 0]', '[]', 'Extrema A', 0);
assert_istrue(ok, text);
assert_istrue(max(abs(result(:, 1) - [-1; 1])) < 1e-10);
assert_istrue(max(abs(result(:, 2) - [2; -2])) < 1e-10);
[ok, text, result] = ti92PolynomialCalculate('[1 0 0]', '[]', 'Shift A(x+p)', 2);
assert_istrue(ok, text);
assert_isequal(result, [1 4 4]);
[ok, text, result] = ti92PolynomialCalculate('[1 0 0]', '[]', 'Scale A(p*x)', 2);
assert_istrue(ok, text);
assert_isequal(result, [4 0 0]);
[ok, text, result] = ti92PolynomialCalculate('[1 0]', '[0 2]', ...
'Definite integral over B', 0);
assert_istrue(ok, text);
assert_isequal(result, 2);
[ok, text, result] = ti92PolynomialCalculate('[1 2]', '[0]', 'Divide A by B', 0);
assert_isfalse(ok);
assert_istrue(isempty(result));
%=============================================================================
