% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls('fMin((x-3)^2,x)');
assert_istrue(contains(rewritten, '''fmin'''));
assert_istrue(contains(rewritten, '''x'''));
rewritten = ti92RewriteSymbolicInspectorCalls('fMax(-(x-2)^2+5,x)');
assert_istrue(contains(rewritten, '''fmax'''));

[ok, text, value] = ti92EvaluateExpression('fMin((x-3)^2,x)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 3');
[ok, text, value] = ti92EvaluateExpression('fMax(-(x-2)^2+5,x)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 2');
[ok, text, value] = ti92EvaluateExpression('fMax(x^3,x)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = infinity');
[ok, text, value] = ti92EvaluateExpression('fMin(x^3,x)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = -infinity');
[ok, text, value] = ti92EvaluateExpression('fMin(exp(-x^2),x)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = infinity or x = -infinity');
[ok, text, value] = ti92EvaluateExpression('fMax(sin(x),x)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '2*n*pi + pi/2'));
[ok, text, value] = ti92EvaluateExpression('fMin(sin(x),x)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '2*n*pi + 3*pi/2'));
[ok, text, value] = ti92EvaluateExpression( ...
'fMax(1-(x-a)^2-(x-b)^2,x)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'a/2 + b/2'));

source = ['fMin((x-3)^2,x) -> low', newline, ...
'fMax(x^3,x) -> high'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.Symbolic'));
assert_isequal(evalin('base', 'low'), 'x = 3');
assert_isequal(evalin('base', 'high'), 'x = infinity');
evalin('base', 'clear(''low'', ''high'')');
[ok, text] = ti92EvaluateExpression('fMin(x^2,x+1)');
assert_isfalse(ok);
assert_istrue(contains(text, 'valid variable name'));
%=============================================================================
