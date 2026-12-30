% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('5!');
assert_istrue(ok, text);
assert_isequal(value, 120);
[ok, text, value] = ti92EvaluateExpression('{5,4,3}!');
assert_istrue(ok, text);
assert_isequal(value, [120 24 6]);
[ok, text, value] = ti92EvaluateExpression('[1,2;3,4]!');
assert_istrue(ok, text);
assert_isequal(value, [1 2;6 24]);
[ok, text, value] = ti92EvaluateExpression('(2+3)!');
assert_istrue(ok, text);
assert_isequal(value, 120);
[ok, text, value] = ti92EvaluateExpression('3!+2!');
assert_istrue(ok, text);
assert_isequal(value, 8);
[ok, text, value] = ti92EvaluateExpression('3!!');
assert_istrue(ok, text);
assert_isequal(value, 720);
[ok, text, value] = ti92EvaluateExpression('sin(3!)');
assert_istrue(ok, text);
assert_isapprox(value, sin(6), 1e-12);
[ok, text, value] = ti92EvaluateExpression('n!', ...
  'EXACT', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'factorial(n)'));
[ok, text, value] = ti92EvaluateExpression('100!', ...
  'EXACT', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_istrue(startsWith(char(value), '933262154439'));
%=============================================================================
[ok, text] = ti92EvaluateExpression('(-1)!');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('1.5!');
assert_isfalse(ok);
assert_isequal(ti92RewriteFactorialOperator('1!=2'), '1!=2');
assert_checkerror("ti92RewriteFactorialOperator('!')", ...
  'Factorial requires a preceding expression.');
assert_isequal(ti92CatalogDescription('5!'), ...
  'Return the factorial of a nonnegative integer expression or each array element.');
%=============================================================================
[ok, text] = ti92ExecuteProgram('5! -> ti92_factorial', 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_factorial'), 120);
evalin('base', 'clear(''ti92_factorial'')');
%=============================================================================
