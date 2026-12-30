% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('1<2 and 2<3');
assert_istrue(ok, text);
assert_isequal(value, true);
[ok, text, value] = ti92EvaluateExpression( ...
  '[1,2,3]>1 and [1,2,3]<3');
assert_istrue(ok, text);
assert_isequal(value, logical([0 1 0]));
[ok, text, value] = ti92EvaluateExpression( ...
  'not ([1,2]>1)');
assert_istrue(ok, text);
assert_isequal(value, logical([1 0]));
[ok, text, value] = ti92EvaluateExpression( ...
  '([1,2]>1) xor ([1,2]<2)');
assert_istrue(ok, text);
assert_isequal(value, logical([1 1]));
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('x>3 and x<4', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x'));
[ok, text, value] = ti92EvaluateExpression('x<0 or x>1', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x'));
[ok, text, value] = ti92EvaluateExpression('not (x=0)', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'Ne(x, 0)'));
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('1 and 2', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, 0);
[ok, text, value] = ti92EvaluateExpression('not 0', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, -1);
assert_isequal(ti92CatalogDescription('x>3 and x<4'), ...
  'Combine scalar, array, or symbolic conditions with Boolean logic.');
%=============================================================================
