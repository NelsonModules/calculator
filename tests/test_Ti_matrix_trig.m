% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
a = [0 1; -1 0];
assert_isapprox(calculator.Trig('sin', a), sinh(1) * a, 1e-11);
assert_isapprox(calculator.Trig('cos', a), cosh(1) * eye(2), 1e-11);
assert_isapprox(calculator.Trig('tan', a), tanh(1) * a, 1e-11);
assert_isapprox(calculator.Trig('sinh', a), sin(1) * a, 1e-11);
assert_isapprox(calculator.Trig('cosh', a), cos(1) * eye(2), 1e-11);
assert_isapprox(calculator.Trig('tanh', a), tan(1) * a, 1e-11);
%=============================================================================
b = [0 .1; .1 0];
assert_isapprox(calculator.Trig('asin', calculator.Trig('sin', b)), b, 1e-11);
assert_isapprox(calculator.Trig('asinh', calculator.Trig('sinh', b)), b, 1e-11);
degrees = calculator.Trig('sin', [0 90; -90 0], 'DEG');
assert_isapprox(degrees, sinh(pi / 2) * a, 1e-11);
assert_checkerror("calculator.Trig('sin',[1 2 3;4 5 6])", ...
  'A trigonometric matrix input must be square.');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('sin([0,1;-1,0])');
assert_istrue(ok, text);
assert_isapprox(value, sinh(1) * a, 1e-11);
[ok, text, value] = ti92EvaluateExpression('sinh([0,1;-1,0])');
assert_istrue(ok, text);
assert_isapprox(value, sin(1) * a, 1e-11);
[ok, text, value] = ti92EvaluateExpression('sinh(x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'sinh(x)');
[ok, text, value] = ti92EvaluateExpression('asinh(x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'asinh(x)');
%=============================================================================
assert_isequal(ti92CatalogDescription('sinh('), ...
  'Evaluate a circular or hyperbolic function for a scalar, list, or square matrix.');
%=============================================================================
