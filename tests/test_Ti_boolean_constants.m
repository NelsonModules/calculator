% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('true');
assert_istrue(ok, text);
assert_isequal(value, true);
assert_isequal(text, 'true');
[ok, text, value] = ti92EvaluateExpression('false');
assert_istrue(ok, text);
assert_isequal(value, false);
assert_isequal(text, 'false');
[ok, text, value] = ti92EvaluateExpression('not true');
assert_istrue(ok, text);
assert_isequal(value, false);
assert_isequal(text, 'false');
[ok, text, value] = ti92EvaluateExpression('true and false');
assert_istrue(ok, text);
assert_isequal(value, false);
assert_isequal(text, 'false');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('true', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'true');
[ok, text, value] = ti92EvaluateExpression('false', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'false');
[ok, text, value] = ti92EvaluateExpression('not false', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, true);
assert_isequal(text, 'true');
%=============================================================================
assert_isequal(ti92FormatValue(logical([1 0 1])), '[true false true]');
assert_isequal(ti92NormalizeBaseValue(true, 'Hex'), true);
assert_isequal(ti92NormalizeBaseValue(false, 'Bin'), false);
[ok, text] = ti92ExecuteProgram('true -> ti92_boolean_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_boolean_value'), true);
evalin('base', 'clear(''ti92_boolean_value'')');
assert_isequal(ti92ConstantCatalogDescription('true'), ...
  'Insert the Boolean true value.');
assert_isequal(ti92ConstantCatalogDescription('false'), ...
  'Insert the Boolean false value.');
%=============================================================================
