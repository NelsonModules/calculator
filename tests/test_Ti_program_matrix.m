% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isequal(calculator.Matrix('augment', [1 -3 2], [5 4]), [1 -3 2 5 4]);
m1 = [1 2; 3 4];
assert_isequal(calculator.Matrix('augment', m1, [5; 6]), [1 2 5; 3 4 6]);
assert_isequal(calculator.Matrix('augmentrows', m1, [5 6]), [1 2; 3 4; 5 6]);
assert_isequal(calculator.Matrix('list4mat', [1 2 3]), [1 2 3]);
assert_isequal(calculator.Matrix('list4mat', [1 2 3 4 5], 2), [1 2; 3 4; 5 0]);
assert_isequal(calculator.Matrix('mat4list', [1 2 3; 4 5 6]), [1 2 3 4 5 6]);
assert_isequal(calculator.Matrix('newmat', 2, 3), zeros(2, 3));
assert_isequal(calculator.Matrix('coldim', [0 1 2; 3 4 5]), 3);
assert_isequal(calculator.Matrix('rowdim', [1 2; 3 4; 5 6]), 3);
assert_isequal(calculator.Matrix('colnorm', [1 -2 3; 4 5 -6]), 9);
assert_isequal(calculator.Matrix('rownorm', [-5 6 -7; 3 4 9; 9 -9 -7]), 25);
assert_isapprox(calculator.Matrix('norm', [1 2; 3 4]), sqrt(30), 1e-12);
%=============================================================================
assert_isequal(calculator.Matrix('mrow', -1 / 3, m1, 2), [1 2; -1 -4 / 3]);
assert_isequal(calculator.Matrix('mrowadd', -3, m1, 1, 2), [1 2; 0 -2]);
assert_isequal(calculator.Matrix('rowadd', [3 4; -3 -2], 1, 2), [3 4; 0 2]);
assert_isequal(calculator.Matrix('rowswap', [1 2; 3 4; 5 6], 1, 3), ...
[5 6; 3 4; 1 2]);
assert_isapprox(calculator.Matrix('ref', [1 2; 2 4]), [1 2; 0 0], 1e-12);
assert_isapprox(calculator.Matrix('rref', [1 2 3; 2 4 7]), ...
[1 2 0; 0 0 1], 1e-12);
%=============================================================================
assert_isequal(calculator.Matrix('polyeval', [1 2 3 4], 2), 26);
assert_isequal(calculator.Matrix('polyeval', [1 2 3 4], [2 -7]), [26 -262]);
assert_isequal(calculator.Matrix('dotp', [1 2], [5 6]), 17);
assert_isequal(calculator.Matrix('crossp', [1 2], [3 4]), [0 0 -2]);
assert_isequal(calculator.Matrix('crossp', [0.1 2.2 -5], [1 -0.5 0]), ...
[-2.5 -5 -2.25]);
assert_isapprox(calculator.Matrix('unitv', [3 4]), [0.6 0.8], 1e-12);
assert_isequal(calculator.Matrix('submat', [1 2 3; 4 5 6; 7 8 9], 2, 1, 3, 2), ...
[4 5; 7 8]);
assert_isequal(calculator.Matrix('sum', [1 3 5 7 9], 3), 21);
assert_isequal(calculator.Matrix('product', [1 2 3 4], 2, 3), 6);
assert_isapprox(calculator.Matrix('simult', [1 2; 3 4], [1; -1]), [-3; 2], 1e-12);
assert_isapprox(calculator.Matrix('simult', [1 2; 3 4], [1 2; -1 -3]), ...
[-3 -7; 2 4.5], 1e-12);
assert_isapprox(sort(calculator.Matrix('eigVl', [2 0; 0 3])), [2 3], 1e-12);
vectors = calculator.Matrix('eigVc', [2 0; 0 3]);
assert_isapprox(sum(abs(vectors) .^ 2, 1), [1 1], 1e-12);
assert_isapprox(abs(det(vectors)), 1, 1e-12);
parts = calculator.Matrix('lu', [6 12 18; 5 14 31; 3 8 18]);
assert_isapprox(parts{1} * parts{2}, ...
parts{3} * [6 12 18; 5 14 31; 3 8 18], 1e-12);
parts = calculator.Matrix('qr', [1 2 3; 4 5 6; 7 8 9]);
assert_isapprox(parts{1} * parts{2}, [1 2 3; 4 5 6; 7 8 9], 1e-12);
assert_isapprox(parts{1}' * parts{1}, eye(3), 1e-12);
%=============================================================================
source = ['[1,2;3,4] -> m1', newline, '[5,6] -> m2', newline, ...
'augment(m1;m2) -> stacked', newline, ...
'mat4list(stacked) -> flat', newline, ...
'list4mat({1,2,3,4,5},2) -> shaped', newline, ...
'polyEval({1,2,3,4},{2,-7}) -> values', newline, ...
'sum({1,3,5,7,9},3) -> total', newline, ...
'product({1,2,3,4},2,3) -> multiplied', newline, ...
'simult([1,2;3,4],[1;-1]) -> solved'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'stacked'), [1 2; 3 4; 5 6]);
assert_isequal(evalin('base', 'flat'), [1 2 3 4 5 6]);
assert_isequal(evalin('base', 'shaped'), [1 2; 3 4; 5 0]);
assert_isequal(evalin('base', 'values'), [26 -262]);
assert_isequal(evalin('base', 'total'), 21);
assert_isequal(evalin('base', 'multiplied'), 6);
assert_isapprox(evalin('base', 'solved'), [-3; 2], 1e-12);
assert_istrue(contains(translated, 'calculator.Matrix(''augmentrows'''));
assert_istrue(contains(translated, 'calculator.Matrix(''list4mat'''));
assert_istrue(contains(translated, 'calculator.Matrix(''polyeval'''));
evalin('base', ['clear(''m1'', ''m2'', ''stacked'', ''flat'', ''shaped'', ', ...
'''values'', ''total'', ''multiplied'', ''solved'')']);
%=============================================================================
source = ['[6,12,18;5,14,31;3,8,18] -> matrix1', newline, ...
'LU matrix1,lower1,upper1,perm1', newline, ...
'QR matrix1,q1,r1'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
matrix1 = evalin('base', 'matrix1');
assert_isapprox(evalin('base', 'lower1 * upper1'), ...
evalin('base', 'perm1 * matrix1'), 1e-12);
assert_isapprox(evalin('base', 'q1 * r1'), matrix1, 1e-12);
assert_istrue(contains(translated, 'calculator.Matrix(''lu'''));
assert_istrue(contains(translated, 'calculator.Matrix(''qr'''));
evalin('base', ...
'clear(''matrix1'', ''lower1'', ''upper1'', ''perm1'', ''q1'', ''r1'')');
[ok, text] = ti92ExecuteProgram('LU [1,2;3,4],lower,upper,1bad', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'Invalid matrix variable name'));
[ok, text] = ti92ExecuteProgram('QR [1,2;3,4],onlyq', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'Invalid QR statement'));
%=============================================================================
