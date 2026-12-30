% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('e^(1)');
assert_istrue(ok, text);
assert_isapprox(value, exp(1), 1e-12);
[ok, text, value] = ti92EvaluateExpression('10^(2)');
assert_istrue(ok, text);
assert_isapprox(value, 100, 1e-12);
[ok, text, value] = ti92EvaluateExpression('exp([0,1,2])');
assert_istrue(ok, text);
assert_isapprox(value, exp([0 1 2]), 1e-12);
[ok, text, value] = ti92EvaluateExpression('10^([0,1,2])');
assert_istrue(ok, text);
assert_isapprox(value, [1 10 100], 1e-12);
%=============================================================================
naturalMatrix = ti92EvaluatePowerMatrix('e');
assert_isapprox(naturalMatrix, [exp(1) 0; 0 exp(2)], 1e-11);
decimalMatrix = ti92EvaluatePowerMatrix('ten');
assert_isapprox(decimalMatrix, [10 0; 0 100], 1e-10);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('e^(x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'exp(x)');
[ok, text, value] = ti92EvaluateExpression('10^(x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '10**x');
[ok, text] = ti92SymbolicEvaluate('e^(x)', 'diff', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, 'exp(x)');
%=============================================================================
[ok, text] = ti92ExecuteProgram('e^(1) -> ti92_exp_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_exp_value'), exp(1), 1e-12);
assert_isequal(ti92CatalogDescription('e^('), ...
  'Raise e to a scalar, list, or square-matrix power.');
assert_isequal(ti92CatalogDescription('10^('), ...
  'Raise 10 to a scalar, list, or square-matrix power.');
evalin('base', 'clear(''ti92_exp_value'')');
%=============================================================================

function value = ti92EvaluatePowerMatrix(operation)
  if strcmp(operation, 'e')
    source = 'exp([1,0;0,2])';
  else
    source = '10^([1,0;0,2])';
  end
  [ok, text, value] = ti92EvaluateExpression(source);
  assert_istrue(ok, text);
end
