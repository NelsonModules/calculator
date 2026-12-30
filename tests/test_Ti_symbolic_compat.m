%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls('getNum(1/x+1/y)');
assert_istrue(contains(rewritten, 'calculator.Symbolic'));
assert_istrue(contains(rewritten, '''numerator'''));
rewritten = ti92RewriteSymbolicInspectorCalls('nSolve(x^2=4,x=1)');
assert_istrue(contains(rewritten, '''nsolve'''));
assert_istrue(contains(rewritten, '''x'', ''1'''));
rewritten = ti92RewriteSymbolicInspectorCalls( ...
'getNum(comDenom(1/x+1/y))');
assert_isequal(numel(strfind(rewritten, 'calculator.Symbolic')), 2);
translated = ti92BasicExpression('tExpand(sin(3*x))');
assert_istrue(contains(translated, '''trigexpand'''));

[ok, text, value] = ti92EvaluateExpression('getNum(1/x+1/y)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x + y'));
[ok, text, value] = ti92EvaluateExpression('getDenom(1/x+1/y)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x*y'));
[ok, text, value] = ti92EvaluateExpression('comDenom(1/x+1/y)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '(x + y)/(x*y)'));
[ok, text, value] = ti92EvaluateExpression('propFrac(4/3)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '1 + 1/3'));
[ok, text, value] = ti92EvaluateExpression('propFrac(-4/3)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '-1 - 1/3'));
[ok, text, value] = ti92EvaluateExpression('tCollect(cos(x)^2)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'cos(2*x)/2'));
[ok, text, value] = ti92EvaluateExpression('tExpand(sin(3*x))');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'sin(x)'));
[ok, text, value] = ti92EvaluateExpression('cFactor(x^2+4/9)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'i'));
[ok, text, value] = ti92EvaluateExpression('cSolve(x^3=-1,x)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x = -1'));
assert_istrue(contains(char(value), 'i'));
[ok, text, value] = ti92EvaluateExpression('cZeros(x^2+1,x)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '-i'));
assert_istrue(contains(char(value), 'i'));
[ok, text, value] = ti92EvaluateExpression('nSolve(x^2=4,x=1)');
assert_istrue(ok, text);
assert_isapprox(value, 2, 1e-10);
[ok, text, value] = ti92EvaluateExpression( ...
'getNum(comDenom(1/x+1/y))');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x + y'));
[ok, text] = ti92EvaluateExpression('cSolve(x^2=1,x+1)');
assert_isfalse(ok);
assert_istrue(contains(text, 'valid variable name'));
%=============================================================================
