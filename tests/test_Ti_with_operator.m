% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls('fMax(.5*x^3-x-2,x)|x<=1');
rewritten = ti92RewriteWithOperator(rewritten);
assert_istrue(contains(rewritten, '''fmax'''));
assert_istrue(contains(rewritten, '''x<=1'''));
rewritten = ti92RewriteWithOperator('x^2+y|x=3 and y=4');
assert_istrue(contains(rewritten, '''with'''));
assert_istrue(contains(rewritten, '''x=3 and y=4'''));

[ok, text, value] = ti92EvaluateExpression('fMax(.5*x^3-x-2,x)|x<=1');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '-0.8164965809'));
[ok, text, value] = ti92EvaluateExpression('fMin(.5*x^3-x-2,x)|x>=1');
assert_istrue(ok, text);
assert_istrue(startsWith(char(value), 'x = 1'));
[ok, text, value] = ti92EvaluateExpression('fMax(a*x^2,x)|a<0');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 0');
[ok, text, value] = ti92EvaluateExpression('fMin(a*x^2,x)|a>0 and x>1');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 1');
[ok, text, value] = ti92EvaluateExpression('x^2+y|x=3 and y=4');
assert_istrue(ok, text);
assert_isequal(value, 13);
[ok, text, value] = ti92EvaluateExpression('sqrt(x^2)|x>0');
assert_istrue(ok, text);
assert_isequal(char(value), 'x');
[ok, text, value] = ti92EvaluateExpression( ...
'fMin(a*x^2,x)|a>0 and x>1', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 1');

assignin('base', 'x', 99);
[ok, text, value] = ti92EvaluateExpression('x^2|x=3');
assert_istrue(ok, text);
assert_isequal(value, 9);
assert_isequal(evalin('base', 'x'), 99);
evalin('base', 'clear(''x'')');

source = ['fMin(.5*x^3-x-2,x)|x>=1 -> constrained', newline, ...
'x^2+y|x=3 and y=4 -> substituted'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.Symbolic'));
assert_istrue(startsWith(evalin('base', 'constrained'), 'x = 1'));
assert_isequal(evalin('base', 'substituted'), 13);
evalin('base', 'clear(''constrained'', ''substituted'')');

[ok, text] = ti92EvaluateExpression('x^2||x=3');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('x^2|');
assert_isfalse(ok);
assert_istrue(contains(text, 'requires an expression and a condition'));
%=============================================================================
