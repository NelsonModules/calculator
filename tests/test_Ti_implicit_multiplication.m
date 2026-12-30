% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assignin('base', 'a', 3);
[ok, text, value] = ti92EvaluateExpression('2pi');
assert_istrue(ok, text);
assert_isapprox(value, 2 * pi, 1e-12);
[ok, text, value] = ti92EvaluateExpression('4 sin(pi/2)');
assert_istrue(ok, text);
assert_isapprox(value, 4, 1e-12);
[ok, text, value] = ti92EvaluateExpression('5(1+2)');
assert_istrue(ok, text);
assert_isequal(value, 15);
[ok, text, value] = ti92EvaluateExpression('(1+2)5');
assert_istrue(ok, text);
assert_isequal(value, 15);
[ok, text, value] = ti92EvaluateExpression('[1,2]a');
assert_istrue(ok, text);
assert_isequal(value, [3 6]);
[ok, text, value] = ti92EvaluateExpression('2(a)');
assert_istrue(ok, text);
assert_isequal(value, 6);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('2[1,2]');
assert_istrue(ok, text);
assert_isequal(value, [2 4]);
[ok, text, value] = ti92EvaluateExpression('(1+2)(3+4)');
assert_istrue(ok, text);
assert_isequal(value, 21);
[ok, text, value] = ti92EvaluateExpression('[1 a]');
assert_istrue(ok, text);
assert_isequal(value, [1 3]);
[ok, text, value] = ti92EvaluateExpression('[2a]');
assert_istrue(ok, text);
assert_isequal(value, 6);
[ok, text, value] = ti92EvaluateExpression('2e3');
assert_istrue(ok, text);
assert_isequal(value, 2000);
%=============================================================================
assignin('base', 'xy', 7);
[ok, text, value] = ti92EvaluateExpression('xy');
assert_istrue(ok, text);
assert_isequal(value, 7);
assignin('base', 'a', [11 12; 21 22]);
[ok, text, value] = ti92EvaluateExpression('a(2)');
assert_istrue(ok, text);
assert_isequal(value, 21);
[ok, text, value] = ti92EvaluateExpression('a[1,2]');
assert_istrue(ok, text);
assert_isequal(value, 12);
assert_isequal(ti92BasicExpression('"2pi"'), '"2pi"');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('2x+3x', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '5*x');
[ok, text] = ti92ExecuteProgram( ...
  '2pi -> ti92_implicit_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_implicit_value'), 2 * pi, 1e-12);
assert_isequal(ti92CatalogDescription('2pi'), ...
  'Multiply adjacent numbers, variables, functions, vectors, or groups.');
evalin('base', 'clear(''a'', ''xy'', ''ti92_implicit_value'')');
%=============================================================================
