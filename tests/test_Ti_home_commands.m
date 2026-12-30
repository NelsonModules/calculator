% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('remain(-7,3)');
assert_istrue(ok, text);
assert_isequal(value, -1);
[ok, text, value] = ti92EvaluateExpression('int(-2.5)');
assert_istrue(ok, text);
assert_isequal(value, -3);
[ok, text, value] = ti92EvaluateExpression('nCr({5,4,3},{2,4,2})');
assert_istrue(ok, text);
assert_isequal(value, [10 1 3]);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('left("Hello",2)');
assert_istrue(ok, text);
assert_isequal(char(value), 'He');
[ok, text, value] = ti92EvaluateExpression('right({1,3,-2,4},3)');
assert_istrue(ok, text);
assert_isequal(value, [3 -2 4]);
[ok, text, value] = ti92EvaluateExpression('mid({1,3,-2,4},2,2)');
assert_istrue(ok, text);
assert_isequal(value, [3 -2]);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('list4mat({1,2,3,4,5},2)');
assert_istrue(ok, text);
assert_isequal(value, [1 2; 3 4; 5 0]);
[ok, text, value] = ti92EvaluateExpression('polyEval({1,2,3,4},{2,-7})');
assert_istrue(ok, text);
assert_isequal(value, [26 -262]);
[ok, text, value] = ti92EvaluateExpression('sum({1,3,5,7,9},3)');
assert_istrue(ok, text);
assert_isequal(value, 21);
[ok, text, value] = ti92EvaluateExpression('product({1,2,3,4},2,3)');
assert_istrue(ok, text);
assert_isequal(value, 6);
[ok, text, value] = ti92EvaluateExpression('[1,2;3,4]''');
assert_istrue(ok, text);
assert_isequal(value, [1 3; 2 4]);
[ok, text, value] = ti92EvaluateExpression('simult([1,2;3,4],[1;-1])');
assert_istrue(ok, text);
assert_isapprox(value, [-3; 2], 1e-12);
[ok, text, value] = ti92EvaluateExpression('eigVl([2,0;0,3])');
assert_istrue(ok, text);
assert_isapprox(sort(value), [2 3], 1e-12);
[ok, text, value] = ti92EvaluateExpression('eigVc([2,0;0,3])');
assert_istrue(ok, text);
assert_isapprox(sum(abs(value) .^ 2, 1), [1 1], 1e-12);
assert_isapprox(abs(det(value)), 1, 1e-12);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('approx(pi)', 'EXACT');
assert_istrue(ok, text);
assert_isapprox(value, pi, 1e-12);
[ok, text, value] = ti92EvaluateExpression('exact(.25)', 'APPROX');
assert_istrue(ok, text);
assert_isequal(value, '1/4');
[ok, text, value] = ti92EvaluateExpression('exact(.33333,.001)', 'AUTO');
assert_istrue(ok, text);
assert_isequal(value, '1/3');
[ok, text, value] = ti92EvaluateExpression('exact(3.5*x+y)', 'AUTO');
assert_istrue(ok, text);
assert_istrue(contains(value, '7*x/2'));
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('left(x<3)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, 'x');
[ok, text, value] = ti92EvaluateExpression('right(x<3)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, '3');
[ok, text, value] = ti92EvaluateExpression( ...
  'solve(y=x^2-2 and x+2*y=-1,{x,y})', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(value, 'x = -3/2 and y = 1/4'));
[ok, text, value] = ti92EvaluateExpression('remain(-7,3)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, -1);
%=============================================================================
fig = Ti('Visible', 'off');
cleanup = onCleanup(@() closeHome(fig));
state = fig.UserData;
evaluate = findall(state.controls.homeTab, 'Text', 'Evaluate');
state.controls.input.Value = 'list4mat({1,2,3,4,5},2)';
fig.UserData = state;
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_isequal(state.lastAnswer, [1 2; 3 4; 5 0]);
assert_istrue(contains(state.controls.status.Text, 'DONE'));
assignin('base', 'ti92_matrix_source', [6 12 18; 5 14 31; 3 8 18]);
state.controls.input.Value = ...
  'LU ti92_matrix_source,ti92_lower,ti92_upper,ti92_permutation';
fig.UserData = state;
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_istrue(contains(state.controls.status.Text, 'DONE'));
assert_isapprox(evalin('base', 'ti92_lower * ti92_upper'), ...
evalin('base', 'ti92_permutation * ti92_matrix_source'), 1e-12);
state.controls.input.Value = 'QR ti92_matrix_source,ti92_q,ti92_r';
fig.UserData = state;
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_istrue(contains(state.controls.status.Text, 'DONE'));
assert_isapprox(evalin('base', 'ti92_q * ti92_r'), ...
evalin('base', 'ti92_matrix_source'), 1e-12);
evalin('base', ['clear(''ti92_matrix_source'', ''ti92_lower'', ', ...
'''ti92_upper'', ''ti92_permutation'', ''ti92_q'', ''ti92_r'')']);
[handled, unused, ok, text] = ...
ti92MatrixInstructionCommand(state, 'LU [1,2;3,4],lower,upper,1bad');
assert_istrue(handled);
assert_isfalse(ok);
assert_istrue(contains(text, 'Invalid matrix variable name'));

function closeHome(fig)
  if isgraphics(fig)
    feval(fig.CloseRequestFcn, fig, []);
  end
end
