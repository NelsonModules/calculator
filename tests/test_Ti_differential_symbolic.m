%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls('d(3x^3-x+7,x,2)');
assert_istrue(contains(rewritten, '''derivativedirect'''));
assert_istrue(contains(rewritten, '''x'', ''2'''));
rewritten = ti92RewriteSymbolicInspectorCalls('deSolve(y''=y,x,y)');
assert_istrue(contains(rewritten, '''desolve'''));
assert_istrue(contains(rewritten, '''x'', ''y'''));
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('d(3x^3-x+7,x)');
assert_istrue(ok, text);
assert_isequal(char(value), '9*x**2 - 1');
[ok, text, value] = ti92EvaluateExpression('d(3*x^3-x+7,x,2)');
assert_istrue(ok, text);
assert_isequal(char(value), '18*x');
[ok, text, value] = ti92EvaluateExpression('d(x^2,x,-1)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x**3/3');
[ok, text, value] = ti92EvaluateExpression('d(x^2,x,0)');
assert_istrue(ok, text);
assert_isequal(char(value), 'x**2');
[ok, text, value] = ti92EvaluateExpression('d(d(x^2*y^3,x),y)');
assert_istrue(ok, text);
assert_isequal(char(value), '6*x*y**2');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('d({x^2,x^3,x^4},x)');
assert_istrue(ok, text);
assert_isequal(char(value), '{2*x, 3*x**2, 4*x**3}');
[ok, text, value] = ti92EvaluateExpression('d([x,x^2;x^3,x^4],x)');
assert_istrue(ok, text);
assert_isequal(char(value), '[1, 2*x; 3*x**2, 4*x**3]');
[ok, text, value] = ti92EvaluateExpression('d(sin(f(x)),x)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'cos(f(x))*Derivative(f(x), x)'));
[ok, text, value] = ti92EvaluateExpression('d(x^3,x)|x=5');
assert_istrue(ok, text);
assert_isequal(char(value), '75');
assignin('base', 'x', 4);
[ok, text, value] = ti92EvaluateExpression('d(x^3,x)');
assert_istrue(ok, text);
assert_isequal(char(value), '48');
evalin('base', 'clear(''x'')');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('deSolve(y''=y,x,y)');
assert_istrue(ok, text);
assert_isequal(char(value), 'y = @1*exp(x)');
[ok, text, value] = ti92EvaluateExpression( ...
'deSolve(y''''+2*y''+y=x^2,x,y)');
assert_istrue(ok, text);
assert_istrue(contains(char(value), '(@1 + @2*x)*exp(-x)'));
assert_istrue(contains(char(value), 'x**2 - 4*x'));
[ok, text, value] = ti92EvaluateExpression( ...
'deSolve(y''=y and y(0)=2,x,y)');
assert_istrue(ok, text);
assert_isequal(char(value), 'y = 2*exp(x)');
[ok, text, value] = ti92EvaluateExpression( ...
'deSolve(y''''+y=0 and y(0)=0 and y''(0)=1,x,y)');
assert_istrue(ok, text);
assert_isequal(char(value), 'y = sin(x)');
[ok, text, value] = ti92EvaluateExpression( ...
['deSolve(w''''-2*w''/x+(9+2/x^2)*w=x*exp(x) and ', ...
'w(pi/6)=0 and w(pi/3)=0,x,w)']);
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'exp(pi/3)*cos(3*x)'));
assert_istrue(contains(char(value), '- exp(pi/6)*sin(3*x)'));
%=============================================================================
source = ['d(x^4,x,2) -> derivative', newline, ...
'deSolve(y''=y and y(0)=3,x,y) -> odeSolution'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.Symbolic'));
assert_isequal(evalin('base', 'derivative'), '12*x**2');
assert_isequal(evalin('base', 'odeSolution'), 'y = 3*exp(x)');
evalin('base', 'clear(''derivative'', ''odeSolution'')');
[ok, text] = ti92EvaluateExpression('d(x^2,x,1/2)');
assert_isfalse(ok);
assert_istrue(contains(text, 'Derivative order must be an integer'));
%=============================================================================
