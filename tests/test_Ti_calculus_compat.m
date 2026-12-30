% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls('limit(sin(x)/x,x,0)');
assert_istrue(contains(rewritten, '''limitdirect'''));
assert_istrue(contains(rewritten, '''x'', ''0'', ''0'''));
rewritten = ti92RewriteSymbolicInspectorCalls('taylor(sin(x),x,6,1)');
assert_istrue(contains(rewritten, '''taylordirect'''));
assert_istrue(contains(rewritten, '''x'', ''6'', ''1'''));
rewritten = ti92RewriteSymbolicInspectorCalls('arcLen(cos(x),x,0,pi)');
assert_istrue(contains(rewritten, '''arclen'''));
rewritten = ti92RewriteSymbolicInspectorCalls('nDeriv(x^3,x)');
assert_istrue(contains(rewritten, '''nderiv'''));
assert_istrue(contains(rewritten, '''0.001'''));
rewritten = ti92RewriteSymbolicInspectorCalls('nInt(exp(-x^2),x,-1,1)');
assert_istrue(contains(rewritten, '''nint'''));

[ok, text, value] = ti92EvaluateExpression('limit(sin(x)/x,x,0)');
assert_istrue(ok, text);
assert_isequal(char(value), '1');
[ok, text, value] = ti92EvaluateExpression('limit(1/x,x,0,1)');
assert_istrue(ok, text);
assert_isequal(char(value), 'infinity');
[ok, text, value] = ti92EvaluateExpression('taylor(sin(x),x,6)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x**5/120'));
assert_istrue(contains(char(value), '- x**3/6'));
[ok, text, value] = ti92EvaluateExpression('arcLen(x,x,0,1)');
assert_istrue(ok, text);
assert_isapprox(value, sqrt(2), 1e-12);
[ok, text, value] = ti92EvaluateExpression('arcLen(cos(x),x,0,pi)');
assert_istrue(ok, text);
assert_isapprox(value, 3.820197789028, 1e-11);
[ok, text, value] = ti92EvaluateExpression('nDeriv(x^3,x,.01)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x**2'));
assert_istrue(contains(char(value), '0.0001'));
[ok, text, value] = ti92EvaluateExpression('nInt(exp(-x^2),x,-1,1)');
assert_istrue(ok, text);
assert_isapprox(value, 1.493648265625, 1e-11);
[ok, text, value] = ti92EvaluateExpression( ...
'limit(getNum((x^2-1)/(x-1)),x,1)');
assert_istrue(ok, text);
assert_isequal(char(value), '2');

source = ['limit(sin(x)/x,x,0) -> lim', newline, ...
'nInt(exp(-x^2),x,-1,1) -> area'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.Symbolic'));
assert_isequal(evalin('base', 'lim'), '1');
assert_isapprox(evalin('base', 'area'), 1.493648265625, 1e-11);
evalin('base', 'clear(''lim'', ''area'')');
[ok, text] = ti92EvaluateExpression('limit(sin(x)/x,x+1,0)');
assert_isfalse(ok);
assert_istrue(contains(text, 'valid variable name'));
%=============================================================================
