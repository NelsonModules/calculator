% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isequal(calculator.Part('cos(pi*x+3)'), 1);
assert_isequal(calculator.Part('cos(pi*x+3)', 0), 'cos');
argument = calculator.Part('cos(pi*x+3)', 1);
assert_istrue(contains(argument, 'pi*x'));
assert_istrue(contains(argument, '3'));
assert_isequal(part(12), 0);
assert_isequal(part(12, 0), '12');
assert_isequal(calculator.Part('x+3'), 2);
assert_isequal(calculator.Part('x+3', 0), '+');
%=============================================================================
assert_isequal(calculator.ExpList('x=2 or x=-1', 'x'), [-1 2]);
assert_isequal(exp4list('solve(x^2-x-2=0,x)', 'x'), [-1 2]);
assert_isequal(calculator.ExpList([3 1 2], 'x'), [3 1 2]);
symbolic = calculator.ExpList('x=a or x=-a', 'x');
assert_isequal(symbolic, {'a', '-a'});
%=============================================================================
rewritten = ti92RewriteSymbolicInspectorCalls( ...
'part(cos(pi*x+3),0)+exp4list(solve(x^2-x-2=0,x),x)');
assert_istrue(contains(rewritten, 'calculator.Part(''cos(pi*x+3)'', 0)'));
assert_istrue(contains(rewritten, 'calculator.ExpList(calculator.Symbolic('));
assert_istrue(contains(rewritten, '''solvereal'''));
[ok, text, value] = ti92EvaluateExpression('part(cos(pi*x+3),0)');
assert_istrue(ok, text);
assert_isequal(value, 'cos');
%=============================================================================
source = ['part(cos(pi*x+3),0) -> operator', newline, ...
'part(cos(pi*x+3),1) -> operand', newline, ...
'exp4list(solve(x^2-x-2=0,x),x) -> solutions'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.Part'));
assert_istrue(contains(translated, 'calculator.ExpList'));
assert_isequal(evalin('base', 'operator'), 'cos');
assert_isequal(evalin('base', 'solutions'), [-1 2]);
assert_istrue(contains(evalin('base', 'operand'), 'pi*x'));
evalin('base', 'clear(''operator'', ''operand'', ''solutions'')');
%=============================================================================
