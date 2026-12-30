% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('log(100)');
assert_istrue(ok, text);
assert_isapprox(value, 2, 1e-12);
[ok, text, value] = ti92EvaluateExpression('ln(exp(1))');
assert_istrue(ok, text);
assert_isapprox(value, 1, 1e-12);
[ok, text, value] = ti92EvaluateExpression('log([10,100,1000])');
assert_istrue(ok, text);
assert_isapprox(value, [1 2 3], 1e-12);
[ok, text, value] = ti92EvaluateExpression('ln([1,exp(1)])');
assert_istrue(ok, text);
assert_isapprox(value, [0 1], 1e-12);
%=============================================================================
matrix = calculator.Log('log', [1 0; 0 100]);
assert_isapprox(matrix, [0 0; 0 2], 1e-12);
matrix = calculator.Log('ln', [1 0; 0 exp(1)]);
assert_isapprox(matrix, [0 0; 0 1], 1e-12);
[ok, text, value] = ti92EvaluateExpression('log([1,0;0,100])');
assert_istrue(ok, text);
assert_isapprox(value, [0 0; 0 2], 1e-12);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('log(100)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '2');
[ok, text, value] = ti92EvaluateExpression('ln(exp(1))', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '1');
[ok, text, value] = ti92EvaluateExpression('log(x)', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'log(x)/log(10)'));
[ok, text, value] = ti92EvaluateExpression('ln(x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'log(x)');
[ok, text] = ti92SymbolicEvaluate('log(x)', 'evaluate', 'x', '0');
assert_istrue(ok, text);
assert_istrue(contains(text, 'log(x)/log(10)'));
%=============================================================================
[ok, text] = ti92ExecuteProgram('log(100) -> ti92_log_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_log_value'), 2, 1e-12);
assert_isequal(ti92CatalogDescription('ln('), ...
  'Evaluate the natural logarithm of a number, list, or square matrix.');
assert_isequal(ti92CatalogDescription('log('), ...
  'Evaluate the base-10 logarithm of a number, list, or square matrix.');
evalin('base', 'clear(''ti92_log_value'')');
%=============================================================================
