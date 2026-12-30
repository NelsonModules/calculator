% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('0h7AC36 and 0h3D5F');
assert_istrue(ok, text);
assert_isequal(value, hex2dec('2C16'));
[ok, text, value] = ti92EvaluateExpression('2 or 1');
assert_istrue(ok, text);
assert_isequal(value, 3);
[ok, text, value] = ti92EvaluateExpression('2 xor 3');
assert_istrue(ok, text);
assert_isequal(value, 1);
[ok, text, value] = ti92EvaluateExpression('not 0');
assert_istrue(ok, text);
assert_isequal(value, -1);
[ok, text, value] = ti92EvaluateExpression('1 or 2 and 3');
assert_istrue(ok, text);
assert_isequal(value, 3);
[ok, text, value] = ti92EvaluateExpression('(1 or 2) and 1');
assert_istrue(ok, text);
assert_isequal(value, 1);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('rotate(0h7AC36)');
assert_istrue(ok, text);
assert_isequal(value, hex2dec('3D61B'));
[ok, text, value] = ti92EvaluateExpression('shift(0h7AC36)');
assert_istrue(ok, text);
assert_isequal(value, hex2dec('3D61B'));
%=============================================================================
[ok, text] = ti92EvaluateExpression('1.5 and 1');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('1 and');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('not');
assert_isfalse(ok);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression( ...
  'solve(y=x^2-2 and x+2*y=-1,{x,y})', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'x = -3/2 and y = 1/4'));
[ok, text] = ti92ExecuteProgram( ...
  '0h7AC36 and 0h3D5F -> ti92_bitwise_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_bitwise_value'), hex2dec('2C16'));
evalin('base', 'clear(''ti92_bitwise_value'')');
%=============================================================================
assert_isequal(ti92CatalogDescription('not 0'), ...
  'Flip every bit in a signed 32-bit integer.');
assert_isequal(ti92CatalogDescription('0h7AC36 and 0h3D5F'), ...
  'Compare two signed 32-bit integers with a bitwise AND.');
%=============================================================================
