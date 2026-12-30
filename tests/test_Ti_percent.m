% <--CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('13%');
assert_istrue(ok, text);
assert_isapprox(value, 0.13, 1e-12);
[ok, text, value] = ti92EvaluateExpression('{1,10,100}%');
assert_istrue(ok, text);
assert_isapprox(value, [0.01 0.1 1], 1e-12);
[ok, text, value] = ti92EvaluateExpression('[1,10;25,100]%');
assert_istrue(ok, text);
assert_isapprox(value, [0.01 0.1;0.25 1], 1e-12);
[ok, text, value] = ti92EvaluateExpression('(20+30)%');
assert_istrue(ok, text);
assert_isapprox(value, 0.5, 1e-12);
[ok, text, value] = ti92EvaluateExpression('sin(30)%', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 0.005, 1e-12);
[ok, text, value] = ti92EvaluateExpression('1e-3%');
assert_istrue(ok, text);
assert_isapprox(value, 1e-5, 1e-14);
%=============================================================================
translated = ti92BasicExpression('13% -> rate', 'RAD');
assert_istrue(contains(translated, '((13)/100)'));
[ok, text] = ti92ExecuteProgram('13% -> ti92_percent', 'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_percent'), 0.13, 1e-12);
evalin('base', 'clear(''ti92_percent'')');
assert_checkerror("ti92RewritePercentOperator('%')", ...
  'Percent requires a preceding expression.');
assert_isequal(ti92CatalogDescription('13%'), ...
  'Divide the preceding value, list, matrix, or expression by 100.');
%=============================================================================
