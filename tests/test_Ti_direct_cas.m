%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls('factor(x^2-3,x)');
assert_istrue(contains(rewritten, '''factordirect'''));
rewritten = ti92RewriteSymbolicInspectorCalls('solve(x^2=4,x)');
assert_istrue(contains(rewritten, '''solvereal'''));
rewritten = ti92RewriteSymbolicInspectorCalls('zeros(x^2=4,x)');
assert_istrue(contains(rewritten, '''zerosreal'''));
assert_isequal(ti92RewriteSymbolicInspectorCalls('zeros(2,3)'), 'zeros(2,3)');
rewritten = ti92RewriteSymbolicInspectorCalls('seq(n^2,n,1,6)');
assert_istrue(contains(rewritten, 'calculator.Sequence'));
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('factor(x^2-4)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '(x - 2)*(x + 2)');
[ok, text, value] = ti92EvaluateExpression('factor(x^2-3,x)', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'sqrt(3)'));
[ok, text, value] = ti92EvaluateExpression('factor(12)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '2**2*3');
[ok, text, value] = ti92EvaluateExpression( ...
'factor({x^2-1,x^2-4},x)', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '(x - 1)*(x + 1)'));
[ok, text, value] = ti92EvaluateExpression('expand((x+y+1)^2)', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '2*x*y'));
[ok, text, value] = ti92EvaluateExpression( ...
'expand(sqrt(x^2))|x>0', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('integrate(x^2,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x**3/3');
[ok, text, value] = ti92EvaluateExpression('integrate(x^2,x,c)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'c + x**3/3');
[ok, text, value] = ti92EvaluateExpression('integrate(x^2,x,0,2)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '8/3');
[ok, text, value] = ti92EvaluateExpression('integrate(x,x,2,0)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '-2');
[ok, text, value] = ti92EvaluateExpression('sum(k^2,k,1,n)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'n*(n + 1)*(2*n + 1)/6');
[ok, text, value] = ti92EvaluateExpression('product(k^2,k,1,n)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'factorial(n)**2');
[ok, text, value] = ti92EvaluateExpression('sum(k,k,4,1)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '-5');
[ok, text, value] = ti92EvaluateExpression('product(1/k,k,4,1)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '6');
%=============================================================================
assignin('base', 'n', 99);
[ok, text, value] = ti92EvaluateExpression('seq(n^2,n,1,6)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, [1 4 9 16 25 36]);
assert_isequal(evalin('base', 'n'), 99);
[ok, text, value] = ti92EvaluateExpression('seq(a*n,n,1,3)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '{a, 2*a, 3*a}');
[ok, text, value] = ti92EvaluateExpression('seq(n,n,5,1,-2)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, [5 3 1]);
[ok, text, value] = ti92EvaluateExpression('sum(seq(n,n,1,10))', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, 55);
evalin('base', 'clear(''n'')');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('solve(x^2-x-2=0,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = -1 or x = 2');
[ok, text, value] = ti92EvaluateExpression('solve(x=x+1,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'false');
[ok, text, value] = ti92EvaluateExpression('solve(x=x,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'true');
[ok, text, value] = ti92EvaluateExpression('solve(5*x-2>=2*x,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x >= 2/3');
[ok, text, value] = ti92EvaluateExpression('solve(sin(x)=0,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = pi*@n1');
[ok, text, value] = ti92EvaluateExpression('solve(x^2=4,x)|x>0', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 2');
[ok, text, value] = ti92EvaluateExpression('solve(a*x=2,x)|a=2', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'x = 1');
[ok, text, value] = ti92EvaluateExpression('zeros(x^2-x-2,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '{-1, 2}');
[ok, text, value] = ti92EvaluateExpression('zeros(x^2+1,x)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '{}');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression( ...
'solve(y=x^2-2 and x+2*y=-1,{x,y})', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x = -3/2 and y = 1/4'));
assert_istrue(contains(char(value), 'x = 1 and y = -1'));
[ok, text, value] = ti92EvaluateExpression( ...
'zeros({x^2+y^2-1,x-y},{x,y})', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'sqrt(2)/2'));
[ok, text, value] = ti92EvaluateExpression('zeros(2,3)', 'AUTO');
assert_istrue(ok, text);
assert_isequal(value, zeros(2, 3));
%=============================================================================
source = ['factor(x^2-4) -> factors', newline, ...
'sum(seq(k,k,1,10)) -> total', newline, ...
'solve(x^2=4,x) -> solutions'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.Symbolic'));
assert_isequal(evalin('base', 'factors'), '(x - 2)*(x + 2)');
assert_isequal(evalin('base', 'total'), 55);
assert_istrue(contains(evalin('base', 'solutions'), 'x = -2'));
evalin('base', 'clear(''factors'', ''total'', ''solutions'')');
[ok, text] = ti92EvaluateExpression('seq(n,n,1,5,0)', 'EXACT');
assert_isfalse(ok);
assert_istrue(contains(text, 'Sequence step must be nonzero'));
%=============================================================================
