% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('e');
assert_istrue(ok, text);
assert_isapprox(value, exp(1), 1e-12);
[ok, text, value] = ti92EvaluateExpression('2e');
assert_istrue(ok, text);
assert_isapprox(value, 2 * exp(1), 1e-12);
[ok, text, value] = ti92EvaluateExpression('2e3');
assert_istrue(ok, text);
assert_isequal(value, 2000);
[ok, text, value] = ti92EvaluateExpression('undef');
assert_istrue(ok, text);
assert_istrue(isnan(value));
assert_isequal(text, 'undef');
[ok, text, value] = ti92EvaluateExpression('infinity');
assert_istrue(ok, text);
assert_istrue(isinf(value) && value > 0);
[ok, text, value] = ti92EvaluateExpression(char(8734));
assert_istrue(ok, text);
assert_istrue(isinf(value) && value > 0);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('e', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'e');
[ok, text, value] = ti92EvaluateExpression('undef', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'undef');
[ok, text, value] = ti92EvaluateExpression('infinity', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'infinity');
[ok, text] = ti92SymbolicEvaluate('e + infinity', 'evaluate', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, 'infinity');
[ok, text, value] = ti92EvaluateExpression('@n1 + 1', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '@n1 + 1');
[ok, text, value] = ti92EvaluateExpression('sin(pi*@n255)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '0');
[ok, text, value] = ti92EvaluateExpression('@n256', 'EXACT');
assert_isfalse(ok);
%=============================================================================
assert_isequal(ti92RewriteSpecialConstants('2e3 + E'), '2e3 + E');
assert_isequal(ti92RewriteSpecialConstants('speed + undefValue'), ...
  'speed + undefValue');
assert_isequal(ti92RewriteSpecialConstants('"e undef infinity"'), ...
  '"e undef infinity"');
[ok, text] = ti92ExecuteProgram('e -> ti92_e_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_e_value'), exp(1), 1e-12);
evalin('base', 'clear(''ti92_e_value'')');
%=============================================================================
assert_isequal(ti92CatalogDescription('e'), ...
  'Insert the natural exponential constant.');
assert_isequal(ti92CatalogDescription('infinity'), ...
  'Insert positive infinity.');
assert_isequal(ti92CatalogDescription('undef'), ...
  'Insert an undefined numeric value.');
assert_isequal(ti92CatalogDescription('@n1'), ...
  'Insert an arbitrary integer parameter in exact calculations.');
%=============================================================================
